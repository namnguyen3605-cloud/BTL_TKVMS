# SCRIPT: 04_cts.tcl (Clock Tree Synthesis)
# ==========================================================================
# ==========================================================================

# 1. LOAD ENVIRONMENT VARIABLES & DATA FROM PLACEMENT
# ==========================================================================
source ./Script/common_setup.tcl

open_mw_lib $mw_design_lib
open_mw_cel 03_placement

echo "==========================================================="
echo " START CLOCK TREE SYNTHESIS (CTS)                          "
echo "==========================================================="

# ==========================================================================
# 2. Pre-CTS Checks
# ==========================================================================
set auto_wire_load_selection true
set_zero_interconnect_delay_mode false

# ==========================================================================
# 3. Non-Default Rules - NDR
# ==========================================================================
define_routing_rule CLOCK_NDR \
    -default_reference_rule \
    -multiplier_spacing 2.0 \
    -multiplier_width 2.0

set_clock_tree_options -routing_rule CLOCK_NDR -layer_list {metal4 metal5 metal6 metal7}

# ==========================================================================
# 4. CTS Constraints
# ==========================================================================
remove_ideal_network [get_ports clk]
set_propagated_clock [all_clocks]

set_clock_tree_options -target_skew 0.1
set_clock_tree_options -max_transition 0.2
set_clock_tree_options -max_fanout 20

# ==========================================================================
# 5. EXECUTE CTS
# ==========================================================================
compile_clock_tree

# ==========================================================================
# 6. REPORT AND SAVE DATABASE
# ==========================================================================
echo "==========================================================="
echo " CLOCK TREE QUALITY CHECK                                  "
echo "==========================================================="
report_clock_tree -summary

save_mw_cel -as 04_cts
close_mw_lib
exit
