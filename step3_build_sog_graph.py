#!/usr/bin/env python3
"""
============================================================================
MasterRTL Step 3: Build SOG Graph with Library Anchoring
============================================================================
Paper Section II-A + II-B:
  "MasterRTL begins by transforming the HDL-code to a representation R,
   facilitating the detailed analysis of RTL."

  "This node-delay model operates as a linear function of the fan-out
   number, whose coefficients are based on the type of the driving node
   operator."

What this script does:
  1. Loads each Yosys JSON from output_json/
  2. Builds a directed NetworkX graph (one node per gate)
  3. Anchors each node with area + delay from the liberty file (Step 2)
  4. Models fan-out-dependent delay: delay = base_delay + coeff × fan_out
  5. Ensures the graph is a DAG (breaks any residual cycles)
  6. Saves as .gpickle to graph_data/sog_anchored/

DFF-Aware DAG Construction:
  - DFF/DLATCH output (Q) port → drives downstream combinational logic
  - DFF/DLATCH input (D) port  → receives from combinational logic
  - Clock/Reset ports (C, R, S, E) → skipped (not data-path)
  - Self-loops → skipped
  This makes register-to-register timing analysis possible.

Usage (Ubuntu):
  python3 step3_build_sog_graph.py

Prerequisites:
  pip3 install networkx
============================================================================
"""
import os
import json
import pickle
import sys
import networkx as nx

# Import liberty parser from Step 2
try:
    from step2_parse_liberty import create_sog_anchor_mapping
except ImportError:
    try:
        from parse_liberty import create_sog_anchor_mapping
    except ImportError:
        print("WARNING: Could not import step2_parse_liberty.py or parse_liberty.py")
        print("   Using fallback hardcoded values")
        create_sog_anchor_mapping = None

# ==============================================================================
# Configuration
# ==============================================================================
INPUT_DIR = "output_json"
OUTPUT_DIR = "graph_data/sog_anchored"
LIB_FILE = "NangateOpenCellLibrary_typical.lib"
ALT_LIB_FILE = "nangate45.lib"

# Sequential cell types and non-data clock/reset port names
SEQ_TYPES = {"$_DFF_", "$_DLATCH_"}
SEQ_CLK_PORTS = {'C', 'CLK', 'CK', 'R', 'RST', 'S', 'SET', 'E', 'EN'}


def is_sequential(ctype):
    """Check if cell type is a sequential element (register/latch)."""
    return any(s in ctype for s in SEQ_TYPES)


def get_anchor_vals(ctype, anchor_map):
    """Match cell type string to anchor area/delay values."""
    for op, vals in anchor_map.items():
        if op in ctype:
            return vals
    return {"area": 1.000, "delay": 0.020}  # default for unknown types


def get_anchor_mapping(lib_path):
    """Get SOG operator → area/delay mapping from liberty file."""
    # Try primary lib file, then alternate name
    actual_path = lib_path
    if not os.path.exists(actual_path):
        actual_path = ALT_LIB_FILE
    if not os.path.exists(actual_path):
        actual_path = None

    if create_sog_anchor_mapping and actual_path:
        print(f"  Parsing library file: {actual_path}")
        sog_map = create_sog_anchor_mapping(actual_path)
        print("  Using actual library RC values")
        return sog_map
    else:
        print("  WARNING: Using fallback NanGate 45nm values")
        return {
            "$_AND_":   {"area": 1.064, "delay": 0.030},
            "$_OR_":    {"area": 1.064, "delay": 0.030},
            "$_XOR_":   {"area": 1.596, "delay": 0.045},
            "$_NOT_":   {"area": 0.532, "delay": 0.015},
            "$_MUX_":   {"area": 2.128, "delay": 0.050},
            "$_DFF_":   {"area": 4.522, "delay": 0.090},
            "$_DLATCH_": {"area": 3.458, "delay": 0.070},
        }


def json_to_sog(json_path, anchor_map):
    """
    Convert Yosys JSON to SOG NetworkX DiGraph.

    Fan-out-dependent delay model (Paper Section II-B):
      delay(node) = base_delay + fanout_coeff × fan_out
      where base_delay ≈ 60% of lib delay (intrinsic)
      and fanout_coeff ≈ 20% of lib delay (RC loading per fan-out)
    """
    with open(json_path, 'r') as f:
        data = json.load(f)

    modules = data.get('modules', {})
    if not modules:
        return nx.DiGraph()

    # Find top module (module with most cells)
    top_mod = max(modules.values(), key=lambda m: len(m.get('cells', {})))
    cells = top_mod.get('cells', {})

    G = nx.DiGraph()

    # --- Add nodes with physical properties ---
    for cell_name, cell_data in cells.items():
        ctype = cell_data.get('type', '')
        anchor = get_anchor_vals(ctype, anchor_map)

        base_delay = anchor['delay'] * 0.6      # intrinsic delay
        fanout_coeff = anchor['delay'] * 0.2     # RC loading per fan-out

        G.add_node(
            cell_name,
            type=ctype,
            area=anchor['area'],
            base_delay=base_delay,
            fanout_coeff=fanout_coeff,
            delay=anchor['delay']  # placeholder, recomputed below
        )

    # --- Build driver table: net_bit → driving cell ---
    drivers = {}
    for cell_name, cell_data in cells.items():
        connections = cell_data.get('connections', {})
        port_dirs = cell_data.get('port_directions', {})
        for port_name, bits in connections.items():
            if port_dirs.get(port_name) == "output":
                for bit in bits:
                    if isinstance(bit, int):
                        drivers[bit] = cell_name

    # --- Add edges (input ports only, skip clock/reset on seq cells) ---
    for cell_name, cell_data in cells.items():
        connections = cell_data.get('connections', {})
        port_dirs = cell_data.get('port_directions', {})
        ctype = cell_data.get('type', '')

        for port_name, bits in connections.items():
            if port_dirs.get(port_name) != "input":
                continue
            # Skip non-data ports on sequential cells
            if is_sequential(ctype) and port_name.upper() in SEQ_CLK_PORTS:
                continue
            for bit in bits:
                if isinstance(bit, int) and bit in drivers:
                    driver_cell = drivers[bit]
                    if driver_cell != cell_name:  # skip self-loops
                        G.add_edge(driver_cell, cell_name)

    # --- Compute fan-out-dependent delays ---
    for node in G.nodes():
        bd = G.nodes[node].get('base_delay', 0.0)
        fc = G.nodes[node].get('fanout_coeff', 0.0)
        fanout = G.out_degree(node)
        G.nodes[node]['delay'] = bd + fc * fanout

    # --- CK/Q Register Splitting (MasterRTL repo: delay_propagation.py) ---
    # Split each sequential node into _CK_ (input half) and _Q_ (output half)
    # This structurally breaks all register feedback loops → true DAG
    seq_nodes = [n for n, d in G.nodes(data=True) if is_sequential(d.get('type', ''))]

    for reg_name in seq_nodes:
        if not G.has_node(reg_name):
            continue

        reg_data = dict(G.nodes[reg_name])
        ck_name = reg_name + '_CK_'  # input half (receives from comb logic)
        q_name = reg_name + '_Q_'    # output half (drives comb logic)

        # Add the two split nodes, copying properties from original
        G.add_node(ck_name, **reg_data)
        G.add_node(q_name, **reg_data)

        # Predecessors → connect to _Q_ (data flows INTO the register)
        for pred in list(G.predecessors(reg_name)):
            G.add_edge(pred, q_name)

        # Successors → connect from _CK_ (data flows OUT of the register)
        for succ in list(G.successors(reg_name)):
            G.add_edge(ck_name, succ)

        # NO edge between _Q_ and _CK_ — this is what breaks the cycle
        G.remove_node(reg_name)

    # Verify DAG
    if not nx.is_directed_acyclic_graph(G):
        # Fallback: DFS back-edge removal for any remaining combinational cycles
        visited = set()
        in_stack = set()
        back_edges = []
        for start in list(G.nodes()):
            if start in visited:
                continue
            dfs_stack = [(start, iter(G.successors(start)))]
            visited.add(start)
            in_stack.add(start)
            while dfs_stack:
                node, children = dfs_stack[-1]
                try:
                    child = next(children)
                    if child not in visited:
                        visited.add(child)
                        in_stack.add(child)
                        dfs_stack.append((child, iter(G.successors(child))))
                    elif child in in_stack:
                        back_edges.append((node, child))
                except StopIteration:
                    in_stack.discard(node)
                    dfs_stack.pop()
        for u, v in back_edges:
            if G.has_edge(u, v):
                G.remove_edge(u, v)

    # --- Recompute fan-out-dependent delays after splitting ---
    for node in G.nodes():
        bd = G.nodes[node].get('base_delay', 0.0)
        fc = G.nodes[node].get('fanout_coeff', 0.0)
        fanout = G.out_degree(node)
        G.nodes[node]['delay'] = bd + fc * fanout

    return G


def main():
    """Process all JSON files and create SOG graphs."""
    if not os.path.exists(INPUT_DIR):
        print(f"ERROR: Input directory '{INPUT_DIR}' not found!")
        print("  Run step1_yosys_sog.py first.")
        sys.exit(1)

    json_files = [f for f in os.listdir(INPUT_DIR) if f.endswith('.json')]
    if not json_files:
        print(f"ERROR: No .json files found in {INPUT_DIR}")
        sys.exit(1)

    os.makedirs(OUTPUT_DIR, exist_ok=True)

    print("=" * 80)
    print("MasterRTL Step 3: Build SOG Graphs (Paper Section II-A + II-B)")
    print("=" * 80)

    anchor_map = get_anchor_mapping(LIB_FILE)

    print(f"\n  Anchor Values (Area/Delay per SOG operator):")
    print("  " + "-" * 50)
    for op, vals in sorted(anchor_map.items()):
        print(f"    {op:<12s} → {vals['area']:6.3f} um²,  {vals['delay']:6.3f} ns")
    print("  " + "-" * 50)

    print(f"\n  Input:   {INPUT_DIR}/")
    print(f"  Output:  {OUTPUT_DIR}/")
    print(f"  Designs: {len(json_files)}")
    print("=" * 80 + "\n")

    success_count = 0
    cycle_warns = 0
    total_nodes = 0
    total_edges = 0

    for idx, filename in enumerate(sorted(json_files), 1):
        design_name = filename.replace('.json', '')
        json_path = os.path.join(INPUT_DIR, filename)
        output_path = os.path.join(OUTPUT_DIR, f"{design_name}.gpickle")

        try:
            G = json_to_sog(json_path, anchor_map)

            if G.number_of_nodes() == 0:
                print(f"  [{idx:3d}/{len(json_files)}] WARN {design_name} - Empty graph")
                continue

            is_dag = nx.is_directed_acyclic_graph(G)
            flag = "DAG-OK" if is_dag else "CYCLE-WARN"
            if not is_dag:
                cycle_warns += 1

            with open(output_path, 'wb') as f:
                pickle.dump(G, f, protocol=pickle.HIGHEST_PROTOCOL)

            total_nodes += G.number_of_nodes()
            total_edges += G.number_of_edges()

            print(f"  [{idx:3d}/{len(json_files)}] OK  {design_name:30s} "
                  f"(N={G.number_of_nodes():6d}, E={G.number_of_edges():7d}) [{flag}]")
            success_count += 1

        except Exception as e:
            print(f"  [{idx:3d}/{len(json_files)}] ERR {design_name} - {str(e)}")

    print("\n" + "=" * 80)
    print(f"  Success:      {success_count}/{len(json_files)} designs")
    print(f"  Cycle warns:  {cycle_warns} designs had residual cycles")
    print(f"  Total Nodes:  {total_nodes:,}")
    print(f"  Total Edges:  {total_edges:,}")
    print(f"  Output:       {OUTPUT_DIR}/")
    print("=" * 80)


if __name__ == "__main__":
    main()
