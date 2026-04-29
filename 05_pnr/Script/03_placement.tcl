# ===================================================================
# SCRIPT: 03_placement.tcl
# ===================================================================

######################################################################
# 1. LOAD DATA FROM POWERPLAN
######################################################################
source ./Script/common_setup.tcl

open_mw_lib $mw_design_lib
open_mw_cel 02_powerplan

######################################################################
# 2. PRE-PLACEMENT CHECKS
######################################################################
echo "=================================================="
echo "          DATABASE QUALITY CHECK                  "
echo "=================================================="
check_physical_design -stage pre_place_opt

#####################################################################
# 3. ÉP OPERATING CONDITION
######################################################################
echo "=================================================="
echo "          TIMING ENGINE                           "
echo "=================================================="

set auto_wire_load_selection true

set logic_lib [lindex [get_object_name [get_libs * -filter "is_physical==false"]] 0]
set op_cond [get_attribute [get_libs $logic_lib] default_operating_conditions]

if {$op_cond != ""} {
    set_operating_conditions $op_cond
    echo "Thành công: Đã chốt PVT -> $op_cond (từ thư viện $logic_lib)"
} else {
    set_operating_conditions typical
    echo "Cảnh báo: Đã chốt PVT -> typical (Chế độ Fallback cứng)"
}

#####################################################################
# 4. IDEAL NETWORK
######################################################################
set high_fanout_nets [get_nets -hierarchical -quiet -filter "net_type == clock || net_type == reset"]
if {[sizeof_collection $high_fanout_nets] > 0} {
    set_ideal_network $high_fanout_nets
    }

######################################################################
# 5. PLACE_OPT
######################################################################
echo "=================================================="
echo "          START PLACE_OPT                         "
echo "=================================================="

set_zero_interconnect_delay_mode true

place_opt -effort low

set_zero_interconnect_delay_mode false
    
######################################################################
# 6. PLACEMENT QUALITY CHECK
######################################################################
echo "=================================================="
echo "             REPORT SAU KHI PLACEMENT             "
echo "=================================================="
preroute_standard_cells -nets {VDD VSS} -connect horizontal
verify_pg_nets

check_legality

report_placement_utilization

report_congestion -grc_based -by_layer -routing_stage global

######################################################################
# 7. SAVE
######################################################################
save_mw_cel -as 03_placement
close_mw_lib
exit
