#!/usr/bin/env python3
"""
============================================================================
MasterRTL Step 1: SOG Generation via Yosys
============================================================================
Paper Section II-A:
  "SOG contains only single-bit registers and five primary single-bit logic
   operations: AND, OR, XOR, NOT, MUX. This SOG generation is achieved
   through the open-source tools like Yosys."

What this script does:
  1. Reads each Verilog (.v) design from designs_v/
  2. Runs Yosys generic synthesis (NO technology mapping / abc):
       read_verilog → hierarchy → proc → memory → techmap → flatten → opt
  3. Writes the bit-level SOG as a JSON netlist to output_json/

The techmap step maps all word-level ops to single-bit gates:
  $_AND_, $_OR_, $_XOR_, $_NOT_, $_MUX_, $_DFF_, $_DLATCH_

CRITICAL: We do NOT run abc or dfflibmap. This keeps the netlist in
generic SOG operators, not technology-mapped standard cells.

Usage (Ubuntu):
  python3 step1_yosys_sog.py

Prerequisites:
  sudo apt-get install -y yosys
============================================================================
"""
import os
import subprocess
import sys

# --- CONFIG ---
INPUT_DIR = "designs_v"
OUTPUT_DIR = "output_json"
LOG_DIR = "sog_logs"


def run_sog_synthesis():
    """Generate SOG (Simple Operator Graph) from Verilog RTL."""

    if not os.path.exists(OUTPUT_DIR):
        os.makedirs(OUTPUT_DIR)
    if not os.path.exists(LOG_DIR):
        os.makedirs(LOG_DIR)

    if not os.path.exists(INPUT_DIR):
        print(f"ERROR: Input directory '{INPUT_DIR}' not found!")
        print(f"   Please create it and add your .v files")
        sys.exit(1)

    files = [f for f in os.listdir(INPUT_DIR) if f.endswith(".v")]

    if not files:
        print(f"WARNING: No .v files found in {INPUT_DIR}")
        sys.exit(0)

    print("=" * 80)
    print("MasterRTL Step 1: SOG Generation (Paper Section II-A)")
    print("=" * 80)
    print(f"  Input:   {INPUT_DIR}/")
    print(f"  Output:  {OUTPUT_DIR}/")
    print(f"  Designs: {len(files)}")
    print()
    print("  Yosys Flow (matches MasterRTL repo exactly):")
    print("    read_verilog → hierarchy → proc → flatten → opt →")
    print("    fsm → opt → memory → opt → techmap → opt → write_json")
    print("    (NO abc / dfflibmap → keeps generic SOG operators)")
    print("=" * 80)

    success_count = 0
    fail_count = 0

    for idx, f in enumerate(files, 1):
        design = f.replace(".v", "")
        json_path = os.path.join(OUTPUT_DIR, f"{design}.json")
        log_path = os.path.join(LOG_DIR, f"{design}.log")

        # Yosys synthesis command — matches MasterRTL repo's run_TinyRocket_sog.ys
        # Order: proc → flatten → opt → fsm → opt → memory → opt → techmap → opt
        cmd = (
            f"read_verilog -sv {os.path.join(INPUT_DIR, f)}; "
            f"hierarchy -auto-top; "
            f"proc; "
            f"flatten; opt; "
            f"fsm; opt; "
            f"memory; opt; "
            f"techmap; opt; "
            f"write_json {json_path}"
        )

        try:
            with open(log_path, "w") as log:
                subprocess.run(
                    ["yosys", "-p", cmd],
                    stdout=log,
                    stderr=subprocess.STDOUT,
                    check=True,
                    timeout=300  # 5 min timeout
                )

            # Verify JSON was created
            if os.path.exists(json_path) and os.path.getsize(json_path) > 0:
                print(f"  [{idx:3d}/{len(files)}] OK   {design}")
                success_count += 1
            else:
                print(f"  [{idx:3d}/{len(files)}] FAIL {design} - Empty output")
                fail_count += 1

        except subprocess.TimeoutExpired:
            print(f"  [{idx:3d}/{len(files)}] FAIL {design} - TIMEOUT (>5min)")
            fail_count += 1
        except subprocess.CalledProcessError:
            print(f"  [{idx:3d}/{len(files)}] FAIL {design} - Yosys error (see {log_path})")
            fail_count += 1
        except FileNotFoundError:
            print("ERROR: 'yosys' not found. Install with: sudo apt-get install -y yosys")
            sys.exit(1)
        except Exception as e:
            print(f"  [{idx:3d}/{len(files)}] FAIL {design} - {str(e)}")
            fail_count += 1

    print()
    print("=" * 80)
    print(f"  Success: {success_count}/{len(files)}")
    print(f"  Failed:  {fail_count}/{len(files)}")
    print(f"  Output:  {OUTPUT_DIR}/")
    print("=" * 80)


if __name__ == "__main__":
    run_sog_synthesis()
