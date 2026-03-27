# =============================================================================
# run_dc_seq.tcl  —  Design Compiler: Synthesis → Netlist + Area
# NanGate 45nm, typical corner, medium effort  (MasterRTL paper setup)
#
# TWO WAYS TO RUN:
#
#   A) MANUALLY (one design at a time) — edit SECTION 0 below, then:
#        dc_shell -no_gui -f run_dc_seq.tcl
#
#   B) AUTOMATED via run_batch.sh (all 63 designs) — no edits needed,
#      run_batch.sh passes variables in automatically.
#
# OUTPUTS:
#   <OUT_DIR>/<DESIGN_NAME>_syn.v  — gate-level netlist  → fed into PT
#   <OUT_DIR>/<DESIGN_NAME>.sdc    — timing constraints  → fed into PT
#   <OUT_DIR>/area_dc.rpt          — area ground-truth label
# =============================================================================


# =========================================================================== #
# SECTION 0 — Edit for MANUAL runs only (ignored when run_batch.sh is used)
# =========================================================================== #
if {![info exists DESIGN_NAME]} { set DESIGN_NAME "adder32"   }
if {![info exists RTL_FILE]}    { set RTL_FILE    "adder32.v" }
if {![info exists CLK_PERIOD]}  { set CLK_PERIOD  1.0         }
if {![info exists OUT_DIR]}     { set OUT_DIR     "."         }
# =========================================================================== #


# --------------------------------------------------------------------------- #
# 1. Library — NanGate 45nm typical corner
# --------------------------------------------------------------------------- #
set target_library "NangateOpenCellLibrary_typical.db"
set link_library   "* NangateOpenCellLibrary_typical.db"


# --------------------------------------------------------------------------- #
# 2. Read RTL
# --------------------------------------------------------------------------- #
read_verilog $RTL_FILE
current_design $DESIGN_NAME
link


# --------------------------------------------------------------------------- #
# 3. Clock constraints — auto-detects clock port name
# --------------------------------------------------------------------------- #
proc find_clock_port {} {
    foreach name {clk clock CLK sys_clk clk_i pclk wb_clk_i clkin clk_in clk0} {
        if {[sizeof_collection [get_ports -quiet $name]] > 0} {
            return $name
        }
    }
    return ""
}

set CLK_PORT [find_clock_port]

if {$CLK_PORT ne ""} {
    puts "INFO: Clock port → $CLK_PORT"
    create_clock [get_ports $CLK_PORT] \
        -name clk \
        -period $CLK_PERIOD \
        -waveform [list 0 [expr {$CLK_PERIOD / 2.0}]]
    set_clock_uncertainty  [expr {$CLK_PERIOD * 0.05}] [get_clocks clk]
    set_clock_transition   [expr {$CLK_PERIOD * 0.02}] [get_clocks clk]
    set_dont_touch_network [get_clocks clk]
    set all_in_no_clk [remove_from_collection [all_inputs] [get_ports $CLK_PORT]]
    set_input_delay  [expr {$CLK_PERIOD * 0.30}] -clock clk $all_in_no_clk
    set_output_delay [expr {$CLK_PERIOD * 0.30}] -clock clk [all_outputs]
} else {
    puts "WARN: No standard clock port found — using virtual clock."
    create_clock -name virt_clk -period $CLK_PERIOD
    set_input_delay  [expr {$CLK_PERIOD * 0.30}] -clock virt_clk [all_inputs]
    set_output_delay [expr {$CLK_PERIOD * 0.30}] -clock virt_clk [all_outputs]
}


# --------------------------------------------------------------------------- #
# 4. I/O environment
# --------------------------------------------------------------------------- #
set_driving_cell -lib_cell INV_X1 -no_design_rule [all_inputs]
set_load 0.01 [all_outputs]


# --------------------------------------------------------------------------- #
# 5. Synthesis — medium effort (MasterRTL paper Section III-A)
# --------------------------------------------------------------------------- #
compile -map_effort medium


# --------------------------------------------------------------------------- #
# 6. Write netlist + SDC into OUT_DIR
# --------------------------------------------------------------------------- #
set NETLIST "$OUT_DIR/${DESIGN_NAME}_syn.v"
set SDC     "$OUT_DIR/${DESIGN_NAME}.sdc"

write -format verilog -hierarchy -output $NETLIST
write_sdc $SDC

puts "INFO: Netlist → $NETLIST"
puts "INFO: SDC     → $SDC"


# --------------------------------------------------------------------------- #
# 7. Area report — ground-truth AREA label for MasterRTL
# --------------------------------------------------------------------------- #
redirect "$OUT_DIR/area_dc.rpt" { report_area }
puts "INFO: Area  → $OUT_DIR/area_dc.rpt"

exit
