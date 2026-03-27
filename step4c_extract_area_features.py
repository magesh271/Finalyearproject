#!/usr/bin/env python3
"""
============================================================================
MasterRTL Step 4c: Area Feature Extraction
============================================================================
Paper Section II-D:
  "Area modeling is more straightforward than timing and power modeling...
   By leveraging the SOG representation, a simple one-stage tree-based
   model achieves accurate area predictions."

  "The total gate area is categorized into sequential and combinational
   components. The prediction of the sequential area is streamlined by
   calculating the product of the total register count in the SOG and
   the area of a standard D-flip-flop cell, as defined in the liberty
   file. For the combinational area, initial calculations are performed
   for all the operators within the SOG based on the liberty file."

Features extracted (design-level):
  - calc_comb_area: sum of all combinational operator areas (from .lib)
  - calc_seq_area: sum of all register areas (from .lib)
  - total_nodes, total_edges
  - num_{AND, OR, XOR, NOT, MUX, DFF, DLATCH}: operator type counts

Usage (Ubuntu):
  python3 step4c_extract_area_features.py

Prerequisites:
  pip3 install networkx
============================================================================
"""
import os
import pickle
import csv
import sys
import networkx as nx

# ==============================================================================
# Configuration
# ==============================================================================
INPUT_DIR = "graph_data/sog_anchored"
OUTPUT_FILE = "X_dataset_area.csv"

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


def extract_area_features(G, design_name):
    """
    Extract design-level area features.

    Sequential area = Σ (area of all DFF/DLATCH nodes)
    Combinational area = Σ (area of all non-sequential nodes)
    """
    calc_comb_area = 0.0
    calc_seq_area = 0.0

    for node, data in G.nodes(data=True):
        ntype = data.get('type', '')
        area = data.get('area', 0.0)
        if is_sequential(ntype, node):
            calc_seq_area += area
        else:
            calc_comb_area += area

    # Count operator types
    op_counts = {op: 0 for op in OP_TYPES}
    for node in G.nodes():
        ntype = G.nodes[node].get('type', '')
        for op in OP_TYPES:
            if op in ntype:
                op_counts[op] += 1
                break

    features = {
        "design": map_design_name(design_name),
        "calc_comb_area": round(calc_comb_area, 6),
        "calc_seq_area": round(calc_seq_area, 6),
        "total_nodes": G.number_of_nodes(),
        "total_edges": G.number_of_edges(),
    }
    for op, count in op_counts.items():
        features[f"num_{op.strip('$_')}"] = count

    return features


def main():
    if not os.path.exists(INPUT_DIR):
        print(f"ERROR: {INPUT_DIR}/ not found. Run step3_build_sog_graph.py first.")
        sys.exit(1)

    graph_files = sorted([f for f in os.listdir(INPUT_DIR) if f.endswith('.gpickle')])
    if not graph_files:
        print(f"ERROR: No .gpickle files in {INPUT_DIR}")
        sys.exit(1)

    print("=" * 80)
    print("MasterRTL Step 4c: Area Feature Extraction (Paper Section II-D)")
    print("=" * 80)
    print(f"  Input:  {INPUT_DIR}/")
    print(f"  Output: {OUTPUT_FILE}")
    print(f"  Graphs: {len(graph_files)}")
    print()
    print("  Paper Compliance:")
    print("    - Sequential area = registers × DFF area (from liberty)")
    print("    - Combinational area = sum of operator areas (from liberty)")
    print("    - SOG-derived features: operator type counts")
    print("=" * 80 + "\n")

    all_area = []

    for idx, filename in enumerate(sorted(graph_files), 1):
        design_name = filename.replace('.gpickle', '')
        graph_path = os.path.join(INPUT_DIR, filename)

        try:
            with open(graph_path, 'rb') as f:
                G = pickle.load(f)

            feats = extract_area_features(G, design_name)
            all_area.append(feats)

            mapped = map_design_name(design_name)
            name_note = f" → {mapped}" if mapped != design_name else ""
            print(f"  [{idx:3d}/{len(graph_files)}] {design_name:30s}{name_note}"
                  f"  → comb={feats['calc_comb_area']:.1f}, seq={feats['calc_seq_area']:.1f}")
        except Exception as e:
            print(f"  [{idx:3d}/{len(graph_files)}] {design_name:30s}  → ERROR: {e}")

    # Write CSV
    if all_area:
        fieldnames = list(all_area[0].keys())
        with open(OUTPUT_FILE, 'w', newline='') as f:
            writer = csv.DictWriter(f, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(all_area)
        print(f"\n  Created {OUTPUT_FILE}: {len(all_area)} designs")
    else:
        print("\n  ERROR: No area features extracted!")
        sys.exit(1)

    print("=" * 80)


if __name__ == "__main__":
    main()
