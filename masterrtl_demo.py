#!/usr/bin/env python3
"""
============================================================
MasterRTL: End-to-End PPA Prediction Demo
============================================================
Usage:
  python3 masterrtl_demo.py --rtl ./designs_v/adder32.v

What this does:
  1. Converts your RTL Verilog into a Structural Object Graph (SOG)
     using Yosys (takes ~2 seconds)
  2. Builds a DAG from the SOG with liberty-anchored delays
  3. Extracts Timing, Power, Area features from the graph
  4. Trains Ridge & Random Forest models on your historical
     aligned datasets (area_aligned.csv, timing_aligned.csv,
     power_aligned.csv) in the ml/ folder
  5. Predicts PPA for your new design instantly

Prerequisites:
  pip install xgboost scikit-learn networkx pandas numpy
  (Yosys must be on $PATH — sudo apt install yosys)
============================================================
"""

import os, sys, json, time, pickle, argparse, shutil, tempfile, warnings
import subprocess
import numpy as np
import pandas as pd
import networkx as nx
warnings.filterwarnings('ignore')

from sklearn.ensemble import RandomForestRegressor
from sklearn.linear_model import Ridge
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import KFold

# ─── Paths ────────────────────────────────────────────────────────────────────
ROOT        = os.path.dirname(os.path.abspath(__file__))
LIB_FILE    = os.path.join(ROOT, "NangateOpenCellLibrary_typical.lib")
ML_AREA_CSV = os.path.join(ROOT, "ml/area/area_aligned.csv")
ML_TIME_CSV = os.path.join(ROOT, "ml/timing/timing_aligned.csv")
ML_PWR_CSV  = os.path.join(ROOT, "ml/power/power_aligned.csv")

# ─── Operator type maps (matching step3/step4 scripts) ─────────────────────────
SOG_AND   = {"$_AND_", "$and", "$_NAND_"}
SOG_OR    = {"$_OR_", "$or", "$_NOR_"}
SOG_XOR   = {"$_XOR_", "$xor", "$_XNOR_"}
SOG_NOT   = {"$_NOT_", "$not", "$_BUF_"}
SOG_MUX   = {"$_MUX_", "$mux", "$_NMUX_"}
SOG_DFF   = {"$_DFF_P_", "$_DFF_N_", "$_DFF_", "$dff", "$dffe", "$sdff"}
SOG_DLAT  = {"$_DLATCH_P_", "$_DLATCH_N_", "$_DLATCH_", "$dlatch"}

# Map gate name → operator category
def classify_gate(gtype):
    g = gtype.lower()
    if any(x in g for x in ["_and_", "$and", "_nand_"]): return "AND"
    if any(x in g for x in ["_or_",  "$or",  "_nor_" ]): return "OR"
    if any(x in g for x in ["_xor_", "$xor", "_xnor_"]): return "XOR"
    if any(x in g for x in ["_not_", "$not", "_buf_" ]): return "NOT"
    if any(x in g for x in ["_mux_", "$mux", "_nmux_"]): return "MUX"
    if any(x in g for x in ["_dff_", "$dff", "$dffe", "$sdff"]): return "DFF"
    if any(x in g for x in ["_dlatch_", "$dlatch"]): return "DLATCH"
    return "OTHER"

def is_seq(gtype):
    c = classify_gate(gtype)
    return c in ("DFF", "DLATCH")

# ─── Step 1: Yosys SOG extraction ─────────────────────────────────────────────
def run_yosys(verilog_file, out_dir, out_name="sog.json"):
    json_out = os.path.join(out_dir, out_name)
    ys_cmd = (
        f"read_verilog {verilog_file}; "
        f"proc; flatten; opt; fsm; opt; memory; opt; techmap; opt; "
        f"write_json {json_out}"
    )
    print(f"  [Yosys] Compiling {os.path.basename(verilog_file)} → SOG JSON ...")
    t0 = time.time()
    result = subprocess.run(
        ["yosys", "-p", ys_cmd],
        capture_output=True, text=True
    )
    elapsed = time.time() - t0
    if result.returncode != 0:
        print("  [Yosys] ERROR:\n", result.stderr[-2000:])
        sys.exit(1)
    print(f"  [Yosys] Done in {elapsed:.1f}s")
    return json_out

# ─── Step 2: Liberty parsing (basic) ──────────────────────────────────────────
def parse_liberty_basic(lib_path):
    """
    Returns a dict: cell_name -> {'area': float, 'delay_ns': float}
    Fast text scan — enough for demo purposes.
    """
    cells = {}
    current_cell = None
    with open(lib_path, 'r', errors='ignore') as f:
        for line in f:
            s = line.strip()
            if s.startswith("cell ("):
                current_cell = s.split("(")[1].rstrip("){").strip()
                cells[current_cell] = {'area': 0.0, 'delay_ns': 0.042}
            elif current_cell and s.startswith("area :"):
                try:
                    cells[current_cell]['area'] = float(s.split(":")[1].strip().rstrip(";"))
                except: pass
    return cells

# ─── Step 3: Build DAG from JSON ──────────────────────────────────────────────
def build_dag(json_path, lib_cells):
    with open(json_path) as f:
        data = json.load(f)

    G = nx.DiGraph()
    modules = data.get("modules", {})
    for mod_name, mod in modules.items():
        cells = mod.get("cells", {})
        nets  = mod.get("netnames", {})

        # Node: one per cell
        for cell_name, cell in cells.items():
            ctype  = cell.get("type", "")
            cat    = classify_gate(ctype)
            area   = lib_cells.get(ctype, {}).get('area', 0.5)
            is_s   = is_seq(ctype)
            G.add_node(cell_name, type=ctype, category=cat,
                       area=area, is_seq=is_s)

        # Edges: driven by net connections
        net_drivers = {}
        for cell_name, cell in cells.items():
            for port, bits in cell.get("connections", {}).items():
                output_ports = {"Y", "Q", "Z", "CO", "S"}
                if port.upper() in output_ports or port in output_ports:
                    for bit in bits:
                        net_drivers[bit] = cell_name

        for cell_name, cell in cells.items():
            for port, bits in cell.get("connections", {}).items():
                input_ports = {"A", "B", "C", "D", "S", "E", "I"}
                if port.upper() in input_ports or port in input_ports:
                    for bit in bits:
                        src = net_drivers.get(bit)
                        if src and src != cell_name:
                            # Skip CK / D to Q edges (break register cycles)
                            if is_seq(cells[cell_name].get("type","")) and port.upper() in {"D","E"}:
                                continue
                            G.add_edge(src, cell_name)

        # Make it a DAG by removing self-loops and cycles iteratively
        G.remove_edges_from(nx.selfloop_edges(G))
        max_iter = 1000
        for _ in range(max_iter):
            if nx.is_directed_acyclic_graph(G):
                break
            try:
                cycle = nx.find_cycle(G)
                # Remove the last edge in the cycle (least harmful cut)
                G.remove_edge(*cycle[-1][:2])
            except nx.NetworkXNoCycle:
                break

    return G

# ─── Step 4a: Timing features ─────────────────────────────────────────────────
def extract_timing_features(G):
    DELAY_WEIGHT = {"AND":0.42, "OR":0.27, "XOR":0.74, "NOT":0.27, "MUX":0.42, "DFF":1.0, "OTHER":0.35}

    acc = {n: 0.0 for n in G.nodes}
    for n in nx.topological_sort(G):
        cat = G.nodes[n].get("category", "OTHER")
        w   = DELAY_WEIGHT.get(cat, 0.35)
        fanout = G.out_degree(n)
        node_delay = w * max(1, fanout)

        if G.nodes[n].get("is_seq", False):
            # DFF-boundary reset
            acc[n] = 0.0
        else:
            preds = list(G.predecessors(n))
            acc[n] = max((acc[p] for p in preds), default=0.0) + node_delay

    max_delay = max(acc.values()) if acc else 0.0
    counts = {k: 0 for k in ["AND","OR","XOR","NOT","MUX","DFF","DLATCH"]}
    for n, d in G.nodes(data=True):
        c = d.get("category","OTHER")
        if c in counts: counts[c] += 1

    return {
        "path_length_nodes": len(G.nodes),
        "accumulated_delay_ns": max_delay,
        "path_num_AND": counts["AND"],
        "path_num_OR": counts["OR"],
        "path_num_XOR": counts["XOR"],
        "path_num_NOT": counts["NOT"],
        "path_num_MUX": counts["MUX"],
        "path_num_DFF": counts["DFF"],
        "path_num_DLATCH": counts["DLATCH"],
    }

# ─── Step 4b: Power features ──────────────────────────────────────────────────
def extract_power_features(G):
    sig_prob = {}
    toggle   = {}
    for n in nx.topological_sort(G):
        cat = G.nodes[n].get("category", "OTHER")
        preds = list(G.predecessors(n))
        if not preds or G.nodes[n].get("is_seq", False):
            p = 0.08   # register / input anchor
        else:
            inputs = [sig_prob.get(p2, 0.08) for p2 in preds]
            if   cat == "AND": p = np.prod(inputs)
            elif cat == "OR":  p = 1 - np.prod([1-x for x in inputs])
            elif cat == "XOR": p = inputs[0] if len(inputs)==1 else inputs[0]*(1-inputs[1]) + (1-inputs[0])*inputs[1]
            elif cat == "NOT": p = 1 - inputs[0]
            elif cat == "MUX": p = 0.5*inputs[0] + 0.5*inputs[1] if len(inputs)>=2 else 0.5
            else:              p = 0.08
        p = float(np.clip(p, 0.0, 1.0))
        sig_prob[n] = p
        toggle[n]   = p * (1 - p)

    total_toggle = sum(toggle.values())
    avg_toggle   = total_toggle / max(1, len(G.nodes))
    fanout_toggle= sum(toggle[n] * G.out_degree(n) for n in G.nodes)
    counts = {k: 0 for k in ["AND","OR","XOR","NOT","MUX","DFF","DLATCH"]}
    for n, d in G.nodes(data=True):
        c = d.get("category","OTHER")
        if c in counts: counts[c] += 1

    return {
        "accumulated_toggle_rate":  total_toggle,
        "avg_toggle_rate":          avg_toggle,
        "sum_fanout_toggle_rate":   fanout_toggle,
        "total_nodes":              len(G.nodes),
        "num_AND":   counts["AND"],
        "num_OR":    counts["OR"],
        "num_XOR":   counts["XOR"],
        "num_NOT":   counts["NOT"],
        "num_MUX":   counts["MUX"],
        "num_DFF":   counts["DFF"],
        "num_DLATCH":counts["DLATCH"],
    }

# ─── Step 4c: Area features ───────────────────────────────────────────────────
def extract_area_features(G):
    comb_area = 0.0
    seq_area  = 0.0
    counts = {k: 0 for k in ["AND","OR","XOR","NOT","MUX","DFF","DLATCH"]}
    for n, d in G.nodes(data=True):
        c    = d.get("category","OTHER")
        area = d.get("area", 0.5)
        if d.get("is_seq", False):
            seq_area  += area
        else:
            comb_area += area
        if c in counts: counts[c] += 1

    return {
        "calc_comb_area": comb_area,
        "calc_seq_area":  seq_area,
        "total_nodes":    len(G.nodes),
        "total_edges":    len(G.edges),
        "num_AND":   counts["AND"],
        "num_OR":    counts["OR"],
        "num_XOR":   counts["XOR"],
        "num_NOT":   counts["NOT"],
        "num_MUX":   counts["MUX"],
        "num_DFF":   counts["DFF"],
    }

# ─── ML Training helpers ───────────────────────────────────────────────────────
def train_ridge(X, y):
    m = make_pipeline(StandardScaler(), Ridge(alpha=10.0))
    m.fit(X, y)
    return m

def train_rf(X, y):
    m = RandomForestRegressor(n_estimators=100, max_depth=8, random_state=42)
    m.fit(X, y)
    return m

# ─── Train Area Model ──────────────────────────────────────────────────────────
def train_area_model(csv_path):
    print("  [ML] Training Area model from", os.path.basename(csv_path))
    df = pd.read_csv(csv_path)
    feat = ['calc_comb_area','calc_seq_area','total_nodes','total_edges',
            'num_AND','num_OR','num_XOR','num_NOT','num_MUX','num_DFF']
    X = df[feat].values
    y = df['Total_Area_um2'].values
    # DFF constant for sequential
    dff_counts = df['num_DFF'].values
    seq_actual = df['Seq_Area_um2'].values
    valid = (dff_counts > 0) & (seq_actual > 0)
    dff_area = float(np.mean(seq_actual[valid] / dff_counts[valid])) if valid.any() else 2.726

    model = train_rf(X, y)
    return model, feat, dff_area

# ─── Train Timing Model ────────────────────────────────────────────────────────
def train_timing_model(csv_path):
    print("  [ML] Training Timing model from", os.path.basename(csv_path))
    df = pd.read_csv(csv_path)
    feat = [c for c in df.columns if c.startswith('path_') and c not in ['path_delay_ns','slack_ns']]
    if 'accumulated_delay_ns' in df.columns: feat.append('accumulated_delay_ns')
    X = df[feat].values
    y = df['path_delay_ns'].values
    model = train_rf(X, y)
    return model, feat

# ─── Train Power Model ─────────────────────────────────────────────────────────
def train_power_model(csv_path):
    print("  [ML] Training Power model from", os.path.basename(csv_path))
    df = pd.read_csv(csv_path)
    label = 'module_total_power_W'
    feat = [c for c in df.columns if c not in ['design','sub_module',label]]
    X = df[feat].values
    y = df[label].values
    model = train_ridge(X, y)
    return model, feat

# ─── MAIN ─────────────────────────────────────────────────────────────────────
def main():
    parser = argparse.ArgumentParser(description="MasterRTL PPA Predictor")
    parser.add_argument('--rtl',  help='Path to input Verilog (.v) file')
    parser.add_argument('--json', help='Path to pre-built Yosys SOG JSON (skips Yosys)')
    args = parser.parse_args()

    if not args.rtl and not args.json:
        parser.error("Please provide --rtl <verilog_file> or --json <sog_json_file>")

    if args.json:
        json_path   = os.path.abspath(args.json)
        design_name = os.path.splitext(os.path.basename(json_path))[0]
        out_dir     = os.path.dirname(json_path)
        use_yosys   = False
    else:
        verilog     = os.path.abspath(args.rtl)
        design_name = os.path.splitext(os.path.basename(verilog))[0]
        out_dir     = os.path.dirname(verilog)   # SAME folder as .v file
        use_yosys   = True

    if use_yosys and not os.path.exists(verilog):
        print(f"ERROR: Verilog file not found: {verilog}")
        sys.exit(1)

    os.makedirs(out_dir, exist_ok=True)

    print()
    print("=" * 60)
    print("  MasterRTL: Pre-Synthesis PPA Estimation")
    print("=" * 60)
    print(f"  Design:  {design_name}")
    if use_yosys:
        print(f"  RTL:     {verilog}")
    print(f"  Output:  {out_dir}")
    print()

    t_start = time.time()

    # ──── Step 1: Yosys or pre-built JSON ────
    json_out_path = os.path.join(out_dir, f"{design_name}_sog.json")

    if use_yosys:
        if shutil.which("yosys") is None:
            print("ERROR: yosys not found on PATH.")
            print("  Install with: sudo apt-get install -y yosys")
            print("  OR supply a pre-built JSON with: --json ./testing/design.json")
            sys.exit(1)
        # Save JSON directly into out_dir (same folder as .v file)
        json_path = run_yosys(verilog, out_dir, out_name=f"{design_name}_sog.json")
        print(f"  [Saved] SOG JSON → {json_path}")
    else:
        if not os.path.exists(json_path):
            print(f"ERROR: JSON file not found: {json_path}")
            sys.exit(1)

    lib_cells = parse_liberty_basic(LIB_FILE) if os.path.exists(LIB_FILE) else {}
    print(f"  [Graph] Building DAG from SOG JSON ...")
    G = build_dag(json_path, lib_cells)

    print(f"  [Graph] {G.number_of_nodes()} nodes, {G.number_of_edges()} edges")

    # ──── Step 2: Feature Extraction ────
    print("\n  [Features] Extracting PPA features from graph ...")
    timing_feat  = extract_timing_features(G)
    power_feat   = extract_power_features(G)
    area_feat    = extract_area_features(G)

    t_extract = time.time()
    print(f"  [Features] Done in {t_extract - t_start:.2f}s")

    # Save extracted features as CSV into out_dir
    feat_csv = os.path.join(out_dir, f"{design_name}_features.csv")
    all_feats = {'design': design_name}
    all_feats.update({f'area_{k}': v  for k, v in area_feat.items()})
    all_feats.update({f'time_{k}': v  for k, v in timing_feat.items()})
    all_feats.update({f'pwr_{k}':  v  for k, v in power_feat.items()})
    pd.DataFrame([all_feats]).to_csv(feat_csv, index=False)
    print(f"  [Saved] Features CSV → {feat_csv}")

    # ──── Step 5: ML Models ────
    print("\n  [ML] Loading and training models from aligned datasets ...")

    # Area
    if os.path.exists(ML_AREA_CSV):
        area_model, area_feats, dff_area_const = train_area_model(ML_AREA_CSV)
        X_area = np.array([[area_feat.get(f, 0.0) for f in area_feats]])
        pred_total_area = float(area_model.predict(X_area)[0])
        pred_seq_area   = area_feat['num_DFF'] * dff_area_const
        pred_comb_area  = max(0, pred_total_area - pred_seq_area)
    else:
        pred_total_area = pred_seq_area = pred_comb_area = float('nan')
        print("  [Area] SKIPPED — area_aligned.csv not found")

    # Timing
    if os.path.exists(ML_TIME_CSV):
        time_model, time_feats = train_timing_model(ML_TIME_CSV)
        X_time = np.array([[timing_feat.get(f, 0.0) for f in time_feats]])
        pred_delay = float(time_model.predict(X_time)[0])
    else:
        pred_delay = float('nan')
        print("  [Timing] SKIPPED — timing_aligned.csv not found")

    # Power
    if os.path.exists(ML_PWR_CSV):
        pwr_model, pwr_feats = train_power_model(ML_PWR_CSV)
        X_pwr = np.array([[power_feat.get(f, 0.0) for f in pwr_feats]])
        pred_power = float(pwr_model.predict(X_pwr)[0])
    else:
        pred_power = float('nan')
        print("  [Power] SKIPPED — power_aligned.csv not found")

    t_end = time.time()

    # Build report string (shared for terminal + file)
    pwr_str = f"{pred_power:>12.4e} W" if pred_power >= 0 else "N/A (more training data needed)"
    report = (
        f"\n{'=' * 60}\n"
        f"  MasterRTL: INSTANT PPA PREDICTION\n"
        f"{'=' * 60}\n"
        f"  Design : {design_name}\n"
        f"  Output : {out_dir}\n"
        f"\n"
        f"  AREA\n"
        f"    Total Area     : {pred_total_area:>12.2f} um2\n"
        f"    Comb  Area     : {pred_comb_area:>12.2f} um2\n"
        f"    Seq   Area     : {pred_seq_area:>12.2f} um2  ({area_feat['num_DFF']} DFFs x {dff_area_const:.3f})\n"
        f"\n"
        f"  TIMING\n"
        f"    Critical Path  : {pred_delay:>12.4f} ns\n"
        f"\n"
        f"  POWER\n"
        f"    Total Power    : {pwr_str}\n"
        f"\n"
        f"  Prediction time  : {t_end - t_start:.2f} seconds\n"
        f"  vs Synopsys DC+PT: ~30 min to 4 hours\n"
        f"{'=' * 60}\n"
    )

    # ──── Print to terminal ────
    print(report)

    # ──── Save report to file ────
    report_path = os.path.join(out_dir, f"{design_name}_ppa_report.txt")
    with open(report_path, 'w') as f:
        f.write(report)
    print(f"  [Saved] PPA Report  → {report_path}")

    print(f"\n  Files saved to: {out_dir}/")
    print(f"    {design_name}_sog.json         (Structural Object Graph)")
    print(f"    {design_name}_features.csv     (Extracted features)")
    print(f"    {design_name}_ppa_report.txt   (PPA prediction report)")


if __name__ == "__main__":
    main()
