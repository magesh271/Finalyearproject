# =============================================================================
# run_pt_seq.tcl  —  PrimeTime: Timing (WNS/TNS) + Power
# NanGate 45nm, typical corner, vector-less power  (MasterRTL paper setup)
#
# TWO WAYS TO RUN:
#
#   A) MANUALLY (one design at a time) — edit SECTION 0 below, then:
#        pt_shell -no_gui -f run_pt_seq.tcl
#
#   B) AUTOMATED via run_batch.sh (all 63 designs) — no edits needed.
#
# PREREQUISITE: run_dc_seq.tcl must have completed successfully first.
#
# OUTPUTS (all in OUT_DIR):
#   timing_pt.rpt        — WNS / TNS  ground-truth labels
#   power_pt.rpt         — hierarchical power ground-truth labels 
#   qor_pt.rpt           — QoR summary
#   timing_paths_pt.rpt  — per-path slack (path-level timing model)
# =============================================================================


# =========================================================================== #
# SECTION 0 — Edit for MANUAL runs only (ignored when run_batch.sh is used)
# =========================================================================== #
if {![info exists DESIGN_NAME]} { set DESIGN_NAME "adder32" }
if {![info exists CLK_PERIOD]}  { set CLK_PERIOD  1.0       }
if {![info exists OUT_DIR]}     { set OUT_DIR     "."       }
# =========================================================================== #


# --------------------------------------------------------------------------- #
# 1. Library — must match DC exactly
# --------------------------------------------------------------------------- #
set target_library "NangateOpenCellLibrary_typical.db"
set link_library   "* NangateOpenCellLibrary_typical.db"


# --------------------------------------------------------------------------- #
# 2. Read synthesised netlist from DC
# --------------------------------------------------------------------------- #
read_verilog "$OUT_DIR/${DESIGN_NAME}_syn.v"
current_design $DESIGN_NAME
link


# --------------------------------------------------------------------------- #
# 3. Apply constraints — reads SDC written by DC (preferred)
#    Falls back to rebuilding manually if SDC is missing
# --------------------------------------------------------------------------- #
set SDC "$OUT_DIR/${DESIGN_NAME}.sdc"

if {[file exists $SDC]} {
    read_sdc $SDC
    puts "INFO: SDC loaded → $SDC"
} else {
    puts "WARN: SDC not found at $SDC — rebuilding constraints manually."
    proc find_clock_port {} {
        # Added 'CLOCK' to support uppercase port names
        foreach name {clk clock CLK CLOCK sys_clk clk_i pclk wb_clk_i clkin clk_in clk0} {
            if {[sizeof_collection [get_ports -quiet $name]] > 0} { return $name }
        }
        return ""
    }
    set CLK_PORT [find_clock_port]
    if {$CLK_PORT ne ""} {
        create_clock [get_ports $CLK_PORT] -name clk -period $CLK_PERIOD \
            -waveform [list 0 [expr {$CLK_PERIOD / 2.0}]]
        set_clock_uncertainty [expr {$CLK_PERIOD * 0.05}] [get_clocks clk]
        set all_in_no_clk [remove_from_collection [all_inputs] [get_ports $CLK_PORT]]
        set_input_delay  [expr {$CLK_PERIOD * 0.30}] -clock clk $all_in_no_clk
        set_output_delay [expr {$CLK_PERIOD * 0.30}] -clock clk [all_outputs]
    } else {
        create_clock -name virt_clk -period $CLK_PERIOD
        set_input_delay  [expr {$CLK_PERIOD * 0.30}] -clock virt_clk [all_inputs]
        set_output_delay [expr {$CLK_PERIOD * 0.30}] -clock virt_clk [all_outputs]
    }
    set_driving_cell -lib_cell INV_X1 [all_inputs]
    set_load 0.01 [all_outputs]
}


# --------------------------------------------------------------------------- #
# 4. Vector-less power analysis  (MasterRTL paper Section II-C)
#    toggle_rate 0.2, static_probability 0.5 — uniform across all designs
# --------------------------------------------------------------------------- #
set power_enable_analysis true
set_switching_activity -static_probability 0.5 -toggle_rate 0.2 [all_inputs]
update_power


# --------------------------------------------------------------------------- #
# 5. Ground-truth reports — become training LABELS for MasterRTL
#
#    timing_pt.rpt       → WNS, TNS  (timing model labels)
#    power_pt.rpt        → hierarchical power (power model label)
#    qor_pt.rpt          → overall quality summary
#    timing_paths_pt.rpt → per-path slacks for path-level timing model
# --------------------------------------------------------------------------- #
redirect "$OUT_DIR/qor_pt.rpt"    { report_qor }
redirect "$OUT_DIR/timing_pt.rpt" { report_timing }

# Extract module-level power for MasterRTL
redirect "$OUT_DIR/power_pt.rpt"  { report_power -hierarchy -levels 1 }

# Extract the worst 200 paths regardless of slack value
redirect "$OUT_DIR/timing_paths_pt.rpt" {
    report_timing \
        -path full \
        -delay max \
        -max_paths 200
}

puts "INFO: timing_pt.rpt       → WNS / TNS labels"
puts "INFO: power_pt.rpt        → hierarchical power label"
puts "INFO: qor_pt.rpt          → QoR summary"
puts "INFO: timing_paths_pt.rpt → path-level slack data"

exit
