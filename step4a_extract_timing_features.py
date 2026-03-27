#!/usr/bin/env python3
"""
============================================================================
MasterRTL Step 4a: Timing Feature Extraction
============================================================================
Paper Section II-B:
  "We then identify the maximum-delay path between the two registers
   in representation R... This is implemented by efficiently propagating
   the node delay across the SOG graph in a topological order."

  Path-level features (Paper Section II-B §3):
    1) Total count of all nodes on the path
    2) Quantity of each operation type (AND, OR, XOR, NOT, MUX, DFF, DLATCH)
    3) Accumulated node delay on this path

  Critical design decision — DFF-boundary reset:
    Sequential nodes RESET accumulated delay. This measures only the
    combinational cone between consecutive registers, matching the paper's
    register-to-register critical path methodology.

What this script does:
  1. Loads each .gpickle SOG graph
  2. Propagates delays topologically with DFF-boundary reset
  3. Identifies endpoints (registers or primary outputs)
  4. Traces back maximum-delay paths
  5. Extracts features from each path
  6. Writes X_dataset_timing.csv

Usage (Ubuntu):
  python3 step4a_extract_timing_features.py

Prerequisites:
  pip3 install networkx
============================================================================
"""
import os
import pickle
import csv
import sys
import networkx as nx
from collections import defaultdict

# ==============================================================================
# Configuration
# ==============================================================================
INPUT_DIR = "graph_data/sog_anchored"
OUTPUT_FILE = "X_dataset_timing.csv"
MAX_PATHS_PER_DESIGN = 200

# SOG operator types (paper Section II-A)
OP_TYPES = ["$_AND_", "$_OR_", "$_XOR_", "$_NOT_", "$_MUX_", "$_DFF_", "$_DLATCH_"]

# Design name mapping: X verilog names -> Y Synopsys names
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
    """Check if node is a sequential element.
    After CK/Q splitting, register nodes have _CK_ or _Q_ suffix."""
    if "$_DFF_" in node_type or "$_DLATCH_" in node_type:
        return True
    # Also detect CK/Q split nodes by name suffix
    if node_name.endswith('_CK_') or node_name.endswith('_Q_'):
        return True
    return False


def count_ops(G, nodes):
    """Count operator types on a given set of nodes."""
    op_counts = {op: 0 for op in OP_TYPES}
    for node in nodes:
        ntype = G.nodes[node].get('type', '')
        for op in OP_TYPES:
            if op in ntype:
                op_counts[op] += 1
                break
    return op_counts


def extract_timing_features(G, design_name):
    """
    Extract register-to-register critical path features.

    Algorithm:
      1. Propagate delays topologically with DFF-boundary reset
      2. Identify endpoints (registers or primary outputs)
      3. Trace back maximum-delay paths
      4. Extract path-level features

    Returns: list of dicts (one per path)
    """
    paths_data = []

    if not nx.is_directed_acyclic_graph(G):
        return paths_data

    # Step 1: Propagate accumulated delays with DFF-boundary reset
    accum_delay = {}
    try:
        for node in nx.topological_sort(G):
            ntype = G.nodes[node].get('type', '')
            node_delay = G.nodes[node].get('delay', 0.0)

            if is_sequential(ntype, node):
                # DFF/DLATCH: Reset — new register-to-register cone starts
                accum_delay[node] = node_delay
            else:
                # Combinational: accum = max(predecessor accum) + own delay
                pred_delays = [accum_delay.get(p, 0.0) for p in G.predecessors(node)]
                max_pred = max(pred_delays) if pred_delays else 0.0
                accum_delay[node] = max_pred + node_delay
    except nx.NetworkXUnfeasible:
        return paths_data

    # Step 2: Identify endpoints and sort by maximum accumulated delay
    endpoints = [
        n for n, d in G.nodes(data=True)
        if (is_sequential(d.get('type', ''), n) or G.out_degree(n) == 0)
        and accum_delay.get(n, 0) > 0
    ]
    
    # Optimize for large designs: ONLY trace back the top N slowest endpoints
    endpoints.sort(key=lambda n: accum_delay.get(n, 0.0), reverse=True)
    top_endpoints = endpoints[:MAX_PATHS_PER_DESIGN]

    # Step 3: Trace back critical paths (only for top endpoints)
    for endpoint in top_endpoints:
        if accum_delay.get(endpoint, 0) == 0:
            continue

        path_nodes = [endpoint]
        current = endpoint

        while G.in_degree(current) > 0:
            predecessors = list(G.predecessors(current))
            best = max(predecessors, key=lambda p: accum_delay.get(p, 0.0))
            path_nodes.append(best)

            # Stop at sequential element (register source)
            if is_sequential(G.nodes[best].get('type', ''), best):
                break
            if accum_delay.get(best, 0.0) <= G.nodes[best].get('delay', 0.0):
                break
            current = best

        path_nodes.reverse()

        # Step 4: Extract features
        path_op_counts = count_ops(G, path_nodes)

        path_features = {
            "design": map_design_name(design_name),
            "path_length_nodes": len(path_nodes),
            "accumulated_delay_ns": round(accum_delay[endpoint], 10),
        }
        for op, cnt in path_op_counts.items():
            op_name = op.strip('$_')
            path_features[f"path_num_{op_name}"] = cnt

        paths_data.append(path_features)

    # Sort final list by delay (slowest first)
    paths_data.sort(key=lambda x: x['accumulated_delay_ns'], reverse=True)
    return paths_data


def main():
    if not os.path.exists(INPUT_DIR):
        print(f"ERROR: {INPUT_DIR}/ not found. Run step3_build_sog_graph.py first.")
        sys.exit(1)

    graph_files = sorted([f for f in os.listdir(INPUT_DIR) if f.endswith('.gpickle')])
    if not graph_files:
        print(f"ERROR: No .gpickle files in {INPUT_DIR}")
        sys.exit(1)

    print("=" * 80)
    print("MasterRTL Step 4a: Timing Feature Extraction (Paper Section II-B)")
    print("=" * 80)
    print(f"  Input:  {INPUT_DIR}/")
    print(f"  Output: {OUTPUT_FILE}")
    print(f"  Graphs: {len(graph_files)}")
    print()
    print("  Paper Compliance:")
    print("    - DFF-boundary delay reset (register-to-register paths)")
    print("    - Fan-out-dependent node delay model")
    print("    - Path features: node count, per-op counts, accumulated delay")
    print("=" * 80 + "\n")

    all_timing = []
    designs_with_paths = []

    for idx, filename in enumerate(sorted(graph_files), 1):
        design_name = filename.replace('.gpickle', '')
        graph_path = os.path.join(INPUT_DIR, filename)

        try:
            with open(graph_path, 'rb') as f:
                G = pickle.load(f)

            feats = extract_timing_features(G, design_name)
            mapped = map_design_name(design_name)
            name_note = f" → {mapped}" if mapped != design_name else ""

            if feats:
                all_timing.extend(feats)
                designs_with_paths.append(design_name)
                print(f"  [{idx:3d}/{len(graph_files)}] {design_name:30s}{name_note}"
                      f"  → {len(feats)} paths, max_delay={feats[0]['accumulated_delay_ns']:.4f}ns")
            else:
                print(f"  [{idx:3d}/{len(graph_files)}] {design_name:30s}{name_note}"
                      f"  → 0 paths")
        except Exception as e:
            print(f"  [{idx:3d}/{len(graph_files)}] {design_name:30s}  → ERROR: {e}")

    # Write CSV
    if all_timing:
        fieldnames = list(all_timing[0].keys())
        with open(OUTPUT_FILE, 'w', newline='') as f:
            writer = csv.DictWriter(f, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(all_timing)
        print(f"\n  Created {OUTPUT_FILE}: {len(all_timing)} rows, {len(designs_with_paths)} designs")
    else:
        print("\n  ERROR: No timing features extracted!")
        sys.exit(1)

    # Summary
    print(f"\n  {'Design':30s} {'Paths':>6s} {'MaxDelay(ns)':>12s}")
    print("  " + "-" * 52)
    by_design = defaultdict(list)
    for row in all_timing:
        by_design[row['design']].append(row['accumulated_delay_ns'])
    for d in sorted(by_design):
        delays = by_design[d]
        print(f"  {d:30s} {len(delays):6d} {max(delays):12.4f}")

    print("=" * 80)


if __name__ == "__main__":
    main()
