#!/usr/bin/env python3
"""
============================================================================
MasterRTL Step 2: Liberty File Parser
============================================================================
Paper Section II-B:
  "These coefficients for each node operator type are approximated using
   the resistance-capacitance (RC) values of the standard cells
   corresponding to the same type, as found in the liberty files."

What this script does:
  1. Parses the NanGate 45nm .lib file
  2. Extracts area (um²) and delay (ns) for each standard cell
  3. Maps SOG operators ($_AND_, $_OR_, etc.) to representative cells
  4. Prints the anchor mapping table

This script is ALSO imported as a module by step3_build_sog_graph.py.
Running it standalone just prints the extracted values for verification.

Usage (Ubuntu):
  python3 step2_parse_liberty.py

Prerequisites:
  pip3 install --no-cache-dir  (no special packages needed, uses only stdlib)
============================================================================
"""
import re


def parse_liberty_file(lib_path):
    """
    Parse .lib file and extract area + delay for each cell type.
    Returns: dict mapping cell_name -> {'area': float, 'delay': float}
    """
    with open(lib_path, 'r') as f:
        content = f.read()

    cell_data = {}

    # Find all cell definitions
    cell_pattern = r'cell\s*\(\s*(\w+)\s*\)\s*\{([^}]*(?:\{[^}]*\}[^}]*)*)\}'

    for match in re.finditer(cell_pattern, content, re.DOTALL):
        cell_name = match.group(1)
        cell_body = match.group(2)

        # Extract area
        area_match = re.search(r'area\s*:\s*([\d.]+)', cell_body)
        area = float(area_match.group(1)) if area_match else 1.0

        # Extract max delay from timing arcs (cell_rise, cell_fall)
        delays = []
        timing_blocks = re.findall(
            r'timing\s*\(\s*\)\s*\{([^}]*(?:\{[^}]*\}[^}]*)*)\}',
            cell_body, re.DOTALL
        )

        for timing_block in timing_blocks:
            for timing_type in ['cell_rise', 'cell_fall']:
                timing_match = re.search(
                    rf'{timing_type}\s*\([^)]*\)\s*\{{([^}}]*)\}}',
                    timing_block, re.DOTALL
                )
                if timing_match:
                    values_str = timing_match.group(1)
                    values_match = re.search(r'values\s*\(\s*"([^"]*)"', values_str)
                    if values_match:
                        values_text = values_match.group(1)
                        numbers = re.findall(r'[\d.]+', values_text)
                        if numbers:
                            delays.extend([float(n) for n in numbers])

        delay = max(delays) if delays else 0.02
        cell_data[cell_name] = {'area': area, 'delay': delay}

    return cell_data


def create_sog_anchor_mapping(lib_path):
    """
    Create mapping from SOG operators to representative library cells.
    Paper: "physical anchors" from the liberty file.

    Returns: dict mapping SOG_op -> {'area': float, 'delay': float}
    """
    cell_data = parse_liberty_file(lib_path)

    sog_mapping = {
        "$_AND_": None,
        "$_OR_": None,
        "$_XOR_": None,
        "$_NOT_": None,
        "$_MUX_": None,
        "$_DFF_": None,
        "$_DLATCH_": None,
    }

    # Search for matching cells in library
    for cell_name, props in cell_data.items():
        cell_lower = cell_name.lower()

        if 'and2' in cell_lower and not sog_mapping["$_AND_"]:
            sog_mapping["$_AND_"] = props
        elif 'or2' in cell_lower and not sog_mapping["$_OR_"]:
            sog_mapping["$_OR_"] = props
        elif 'xor2' in cell_lower and not sog_mapping["$_XOR_"]:
            sog_mapping["$_XOR_"] = props
        elif 'inv' in cell_lower and not sog_mapping["$_NOT_"]:
            sog_mapping["$_NOT_"] = props
        elif 'mux' in cell_lower and not sog_mapping["$_MUX_"]:
            sog_mapping["$_MUX_"] = props
        elif 'dff' in cell_lower and not sog_mapping["$_DFF_"]:
            sog_mapping["$_DFF_"] = props
        elif 'latch' in cell_lower and not sog_mapping["$_DLATCH_"]:
            sog_mapping["$_DLATCH_"] = props

    # Fill in defaults for missing mappings
    default_props = {'area': 1.0, 'delay': 0.02}
    for op in sog_mapping:
        if not sog_mapping[op]:
            sog_mapping[op] = default_props.copy()

    return sog_mapping


def main():
    """Standalone test: parse liberty and print anchor table."""
    lib_file = "NangateOpenCellLibrary_typical.lib"

    print("=" * 80)
    print("MasterRTL Step 2: Liberty File Parser (Paper Section II-B)")
    print("=" * 80)

    print(f"\n  Parsing {lib_file}...")
    cell_data = parse_liberty_file(lib_file)
    print(f"  Found {len(cell_data)} cells in library")

    print("\n  Creating SOG operator → standard cell mapping...")
    sog_map = create_sog_anchor_mapping(lib_file)

    print("\n  SOG Operator Anchors (from actual .lib file):")
    print("  " + "-" * 60)
    print(f"  {'Operator':<12s}  {'Area (um²)':>10s}  {'Delay (ns)':>12s}")
    print("  " + "-" * 60)
    for op, props in sog_map.items():
        print(f"  {op:<12s}  {props['area']:>10.3f}  {props['delay']:>12.6f}")
    print("  " + "-" * 60)

    print("\n  These values are used by step3_build_sog_graph.py to anchor")
    print("  node delays and areas in the SOG representation.")
    print("=" * 80)

    return sog_map


if __name__ == "__main__":
    main()
