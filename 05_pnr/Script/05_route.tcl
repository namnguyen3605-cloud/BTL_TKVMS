# ==========================================================================
# SCRIPT: 05_route.tcl (Signal Routing)
# ==========================================================================
source ./Script/common_setup.tcl

open_mw_lib $mw_design_lib
open_mw_cel 04_cts

echo "==========================================================="
echo " START ROUTING                                             "
echo "==========================================================="

# --------------------------------------------------------------------------
# 1. PRE-ROUTE SETUP
# --------------------------------------------------------------------------
set_zero_interconnect_delay_mode false
set auto_wire_load_selection true

check_legality

# --------------------------------------------------------------------------
# 2. DETAIL ROUTING
# --------------------------------------------------------------------------
route_opt -effort low

# --------------------------------------------------------------------------
# 3. POST-ROUTE FIXING
# --------------------------------------------------------------------------
route_zrt_detail -incremental true

# --------------------------------------------------------------------------
# 4. ROUTE QUALITY CHECK
# --------------------------------------------------------------------------
echo "==========================================================="
echo " ROUTE QUALITY CHECK"
echo "==========================================================="
verify_zrt_route
verify_lvs
report_constraint -all_violators -significant_digits 4

group_path -name reg2reg -from [all_registers] -to [all_registers]
group_path -name in2reg -from [all_inputs] -to [all_registers]
group_path -name reg2out -from [all_registers] -to [all_outputs]
group_path -name in2out -from [all_inputs] -to [all_outputs]

# --------------------------------------------------------------------------
# 5. WRITE NETLIST, SDC
# --------------------------------------------------------------------------
sh mkdir -p output

write_verilog ./output/timer_top_chipfinish.v
write_sdc ./output/timer_top_chipfinish.sdc

# --------------------------------------------------------------------------
# 6. SAVE DATABASE
# --------------------------------------------------------------------------
save_mw_cel -as 05_route
close_mw_lib
exit
