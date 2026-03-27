#!/usr/bin/env python3
"""
============================================================================
MasterRTL Step 4b: Power Feature Extraction
============================================================================
Paper Section II-C:
  "This is the first cross-design RTL-stage power model that incorporates
   toggle rates as a primary input."

  Toggle Rate Propagation (Boolean Probability Model):
    - Signal probability P(x) = probability of signal being logic-1
    - AND(a,b):       P_out = P_a × P_b
    - OR(a,b):        P_out = 1 - (1-P_a)(1-P_b)
    - XOR(a,b):       P_out = P_a + P_b - 2×P_a×P_b
    - NOT(a):         P_out = 1 - P_a
    - MUX(a,b,sel):   P_out = P_sel×P_a + (1-P_sel)×P_b
    - Toggle Rate:    TR = P × (1-P)  [matches MasterRTL repo]
    - Initial P:      0.08 (from DC SAIF default, matches repo)

  Module-Level Features (tree-based model):
    1) Sum of toggle rate
    2) Average toggle rate
    3) Sum of (fan-out × toggle_rate) on each node
    4) Total number of nodes

  Module-Level Decomposition:
    "We decompose the design into M parts, based on the RTL module
     hierarchy... we focus on the partitioning modules one level
     below the top module."

Usage (Ubuntu):
  python3 step4b_extract_power_features.py

Prerequisites:
  pip3 install networkx
============================================================================
"""
import os
import re
import json
import pickle
import csv
import sys
import networkx as nx
from collections import defaultdict

# ==============================================================================
# Configuration
# ==============================================================================
GRAPH_DIR = "graph_data/sog_anchored"
JSON_DIR = "output_json"
DESIGNS_DIR = "designs_v"
OUTPUT_FILE = "X_dataset_power.csv"

OP_TYPES = ["$_AND_", "$_OR_", "$_XOR_", "$_NOT_", "$_MUX_", "$_DFF_", "$_DLATCH_"]

NAME_MAP = {
    '16bitadder':   'adder_16bit',
    '8bitadder':    'adder_8bit',
    '16bitcounter': 'counter',
    '8bitcounter':  'counter',
    'fifisync':     'fifo_sync',
    'usb_funct':    'usbf_crc16crc_in',
    'aes_core':     'aes_cipher_topclk',
    'fulladder':    'full_adder_seq',
}


def map_design_name(name):
    return NAME_MAP.get(name, name)


def is_sequential(node_type, node_name=''):
    """Check if node is sequential (including CK/Q split nodes)."""
    if "$_DFF_" in node_type or "$_DLATCH_" in node_type:
        return True
    if node_name.endswith('_CK_') or node_name.endswith('_Q_'):
        return True
    return False


def count_ops(G, nodes):
    op_counts = {op: 0 for op in OP_TYPES}
    for node in nodes:
        ntype = G.nodes[node].get('type', '')
        for op in OP_TYPES:
            if op in ntype:
                op_counts[op] += 1
                break
    return op_counts


def get_module_partitions(design_name):
    """
    Parse original Verilog to find sub-module definitions.
    Maps each cell to its originating sub-module using Yosys JSON 'src' attribute.
    Returns dict: cell_name → sub_module_name, or None if no hierarchy.
    """
    verilog_path = os.path.join(DESIGNS_DIR, f"{design_name}.v")
    json_path = os.path.join(JSON_DIR, f"{design_name}.json")

    if not os.path.exists(verilog_path) or not os.path.exists(json_path):
        return None

    # Parse Verilog for module boundaries
    module_ranges = []
    try:
        with open(verilog_path, 'r', errors='replace') as f:
            lines = f.readlines()

        current_module = None
        start_line = 0
        for i, line in enumerate(lines, 1):
            mod_match = re.match(r'\s*module\s+(\w+)', line)
            if mod_match:
                if current_module:
                    module_ranges.append((current_module, start_line, i - 1))
                current_module = mod_match.group(1)
                start_line = i
            elif re.match(r'\s*endmodule', line) and current_module:
                module_ranges.append((current_module, start_line, i))
                current_module = None

        if current_module:
            module_ranges.append((current_module, start_line, len(lines)))
    except Exception:
        return None

    if len(module_ranges) <= 1:
        return None

    # Load Yosys JSON for src attributes
    try:
        with open(json_path) as f:
            data = json.load(f)
        modules = data.get('modules', {})
        if not modules:
            return None
        top_mod = max(modules.values(), key=lambda m: len(m.get('cells', {})))
        cells = top_mod.get('cells', {})
    except Exception:
        return None

    # Map each cell to its sub-module via source line
    cell_to_module = {}
    verilog_basename = os.path.basename(verilog_path)

    for cell_name, cell_data in cells.items():
        src = cell_data.get('attributes', {}).get('src', '')
        if not src or verilog_basename not in src:
            cell_to_module[cell_name] = 'TOP'
            continue

        line_match = re.search(r':(\d+)', src)
        if not line_match:
            cell_to_module[cell_name] = 'TOP'
            continue

        src_line = int(line_match.group(1))
        assigned = 'TOP'
        for mod_name, mod_start, mod_end in module_ranges:
            if mod_start <= src_line <= mod_end:
                assigned = mod_name
                break
        cell_to_module[cell_name] = assigned

    return cell_to_module if len(set(cell_to_module.values())) > 1 else None


def extract_power_features(G, design_name, module_map=None):
    """
    Boolean probability toggle rate propagation + module-level features.
    """
    # Step 1: Initialize signal probabilities
    # Repo default: P=0.08 (from Design Compiler SAIF when available)
    # Paper: "toggle rates sourced from SAIF files generated by EDA tools"
    INIT_TOGGLE = 0.08  # MasterRTL repo default for Reg/Input/Output
    sig_prob = {}
    for node, data in G.nodes(data=True):
        sig_prob[node] = INIT_TOGGLE

    # Step 2: Propagate signal probabilities topologically
    try:
        for node in nx.topological_sort(G):
            ntype = G.nodes[node].get('type', '')

            if is_sequential(ntype, node) or G.in_degree(node) == 0:
                continue  # Keep initial value (0.08)

            predecessors = list(G.predecessors(node))
            pred_probs = [sig_prob.get(p, 0.5) for p in predecessors]

            if not pred_probs:
                continue

            if "$_AND_" in ntype:
                p_out = 1.0
                for p in pred_probs:
                    p_out *= p
                sig_prob[node] = p_out
            elif "$_OR_" in ntype:
                p_out = 1.0
                for p in pred_probs:
                    p_out *= (1.0 - p)
                sig_prob[node] = 1.0 - p_out
            elif "$_XOR_" in ntype:
                if len(pred_probs) >= 2:
                    pa, pb = pred_probs[0], pred_probs[1]
                    sig_prob[node] = pa + pb - 2.0 * pa * pb
                else:
                    sig_prob[node] = pred_probs[0]
            elif "$_NOT_" in ntype:
                sig_prob[node] = 1.0 - pred_probs[0]
            elif "$_MUX_" in ntype:
                if len(pred_probs) >= 3:
                    pa, pb, ps = pred_probs[0], pred_probs[1], pred_probs[2]
                    sig_prob[node] = ps * pa + (1.0 - ps) * pb
                elif len(pred_probs) >= 2:
                    sig_prob[node] = 0.5 * pred_probs[0] + 0.5 * pred_probs[1]
                else:
                    sig_prob[node] = pred_probs[0]
            else:
                sig_prob[node] = sum(pred_probs) / len(pred_probs)
    except nx.NetworkXUnfeasible:
        pass

    # Step 3: Convert to toggle rates: TR = P × (1-P)
    # MasterRTL repo uses P*(1-P), NOT 2*P*(1-P)
    toggle_rates = {}
    for node, p in sig_prob.items():
        toggle_rates[node] = p * (1.0 - p)

    # Step 4: Module-level feature aggregation
    module_nodes = defaultdict(list)
    for node in G.nodes():
        mod = module_map.get(node, 'TOP') if module_map else 'TOP'
        module_nodes[mod].append(node)

    all_features = []
    mapped_name = map_design_name(design_name)

    for mod_name, nodes in module_nodes.items():
        n_mod = len(nodes)
        if n_mod == 0:
            continue

        # Paper features for tree-based power model:
        mod_toggle = sum(toggle_rates.get(n, 0.0) for n in nodes)

        sum_fanout_toggle = 0.0
        for node in nodes:
            fanout = G.out_degree(node)
            tr = toggle_rates.get(node, 0.0)
            sum_fanout_toggle += fanout * tr

        op_counts = count_ops(G, nodes)

        features = {
            "design": mapped_name,
            "sub_module": mod_name,
            "accumulated_toggle_rate": round(mod_toggle, 10),
            "avg_toggle_rate": round(mod_toggle / n_mod, 10),
            "sum_fanout_toggle_rate": round(sum_fanout_toggle, 10),
            "total_nodes": n_mod,
        }
        for op, cnt in op_counts.items():
            features[f"num_{op.strip('$_')}"] = cnt

        all_features.append(features)

    return all_features


def main():
    if not os.path.exists(GRAPH_DIR):
        print(f"ERROR: {GRAPH_DIR}/ not found. Run step3_build_sog_graph.py first.")
        sys.exit(1)

    graph_files = sorted([f for f in os.listdir(GRAPH_DIR) if f.endswith('.gpickle')])
    if not graph_files:
        print(f"ERROR: No .gpickle files in {GRAPH_DIR}")
        sys.exit(1)

    print("=" * 80)
    print("MasterRTL Step 4b: Power Feature Extraction (Paper Section II-C)")
    print("=" * 80)
    print(f"  Input:  {GRAPH_DIR}/")
    print(f"  Output: {OUTPUT_FILE}")
    print(f"  Graphs: {len(graph_files)}")
    print()
    print("  Paper Compliance:")
    print("    - Boolean probability toggle rate propagation")
    print("    - Module-level decomposition from RTL hierarchy")
    print("    - Features: sum_toggle, avg_toggle, sum(fanout×toggle), num_nodes")
    print("=" * 80 + "\n")

    all_power = []

    for idx, filename in enumerate(sorted(graph_files), 1):
        design_name = filename.replace('.gpickle', '')
        graph_path = os.path.join(GRAPH_DIR, filename)

        try:
            with open(graph_path, 'rb') as f:
                G = pickle.load(f)

            module_map = get_module_partitions(design_name)
            feats = extract_power_features(G, design_name, module_map=module_map)
            all_power.extend(feats)

            mapped = map_design_name(design_name)
            name_note = f" → {mapped}" if mapped != design_name else ""
            print(f"  [{idx:3d}/{len(graph_files)}] {design_name:30s}{name_note}"
                  f"  → {len(feats)} modules")
        except Exception as e:
            print(f"  [{idx:3d}/{len(graph_files)}] {design_name:30s}  → ERROR: {e}")

    # Write CSV
    if all_power:
        fieldnames = list(all_power[0].keys())
        with open(OUTPUT_FILE, 'w', newline='') as f:
            writer = csv.DictWriter(f, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(all_power)
        print(f"\n  Created {OUTPUT_FILE}: {len(all_power)} rows")
    else:
        print("\n  ERROR: No power features extracted!")
        sys.exit(1)

    print("=" * 80)


if __name__ == "__main__":
    main()
