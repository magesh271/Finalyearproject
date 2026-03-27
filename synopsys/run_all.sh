#!/bin/bash
# =============================================================================
# run_batch.sh  —  Runs DC then PT for all .v files automatically
#
# HOW TO USE:
#   1. Put all .v files, run_dc_seq.tcl, run_pt_seq.tcl in the same folder
#   2. chmod +x run_batch.sh
#   3. ./run_batch.sh
# =============================================================================

CLK_PERIOD="0.3"       # clock period in ns
RTL_DIR="."            # folder with the .v files
RESULTS_DIR="./results"

mkdir -p "$RESULTS_DIR"
PASS=0; FAIL_DC=(); FAIL_PT=()

echo "Starting automated RTL to PPA extraction flow..."

# Loop through every .v file in the directory
for RTL_FILE in "$RTL_DIR"/*.v; do
    
    # Skip if no .v files are found
    [ -e "$RTL_FILE" ] || continue

    # Extract just the filename without the path and extension
    FILE_BASE=$(basename "$RTL_FILE" .v)

    # Automatically extract the module name from the Verilog file
    # This looks for the first line starting with 'module' and grabs the next word
    DESIGN=$(grep -E -m 1 '^[[:space:]]*module[[:space:]]+' "$RTL_FILE" | awk '{print $2}' | sed 's/[#;(]//g')

    # Fallback just in case the extraction fails
    if [ -z "$DESIGN" ]; then
        echo "  [WARN] Could not auto-detect module name for $FILE_BASE.v. Using filename."
        DESIGN="$FILE_BASE"
    fi

    echo ""
    echo "============================================================"
    echo "  Module: $DESIGN  (File: ${FILE_BASE}.v)"
    echo "============================================================"

    OUT_DIR="$RESULTS_DIR/$DESIGN"
    mkdir -p "$OUT_DIR"

    # ================================================================ #
    # STEP 1 — Design Compiler
    # ================================================================ #
    echo "  [DC]  Running Synthesis..."
    dc_shell \
        -x "set DESIGN_NAME {$DESIGN}; set RTL_FILE {$RTL_FILE}; set OUT_DIR {$OUT_DIR}; set CLK_PERIOD $CLK_PERIOD" \
        -f run_dc_seq.tcl \
        > "$OUT_DIR/dc.log" 2>&1
    DC_RC=$?

    if [ $DC_RC -ne 0 ] || [ ! -f "$OUT_DIR/${DESIGN}_syn.v" ]; then
        echo "  [DC FAIL]  See $OUT_DIR/dc.log"
        FAIL_DC+=("$DESIGN")
        continue
    fi
    echo "  [DC]  Done"

    # ================================================================ #
    # STEP 2 — PrimeTime
    # ================================================================ #
    echo "  [PT]  Running STA & Power Analysis..."
    pt_shell \
        -x "set DESIGN_NAME {$DESIGN}; set OUT_DIR {$OUT_DIR}; set CLK_PERIOD $CLK_PERIOD" \
        -file run_pt_seq.tcl \
        -output_log_file "$OUT_DIR/pt.log"
    PT_RC=$?

    if [ $PT_RC -ne 0 ] || [ ! -f "$OUT_DIR/timing_pt.rpt" ]; then
        echo "  [PT FAIL]  See $OUT_DIR/pt.log"
        FAIL_PT+=("$DESIGN")
        continue
    fi
    echo "  [PT]  Done"
    PASS=$((PASS + 1))

done

# Summary
echo ""
echo "============================================================"
echo "  DONE:  $PASS succeeded"
[ ${#FAIL_DC[@]} -gt 0 ] && echo "  DC failures : ${FAIL_DC[*]}"
[ ${#FAIL_PT[@]} -gt 0 ] && echo "  PT failures : ${FAIL_PT[*]}"
echo "============================================================"
