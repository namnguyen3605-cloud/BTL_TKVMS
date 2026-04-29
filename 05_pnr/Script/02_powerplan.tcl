#===================================================================
# SCRIPT: 02_powerplan.tcl (Power Network Synthesis - PNS)
# ===================================================================

######################################################################
# 1. LOAD ENVIRONMENT VARIABLES & DATA FROM FLOORPLAN STEP
######################################################################
source ./Script/common_setup.tcl

open_mw_lib $mw_design_lib
open_mw_cel 01_floorplan

######################################################################
# 2. CREATE POWER RING & BLOCK SHIELDING
######################################################################
create_rectangular_rings -nets {VDD VSS} -around core \
    -left_offset 1.5 -left_segment_layer metal10 -left_segment_width 2.0 \
    -right_offset 1.5 -right_segment_layer metal10 -right_segment_width 2.0 \
    -bottom_offset 1.5 -bottom_segment_layer metal9 -bottom_segment_width 2.0 \
    -top_offset 1.5 -top_segment_layer metal9 -top_segment_width 2.0

######################################################################
# 3. CREATE POWER MESH
######################################################################
create_power_straps -direction vertical \
    -nets {VDD VSS} \
    -layer metal8 \
    -width 2.0 -start_at 20.0 -pitch 26.0 -num_placement 2

######################################################################
# 4. CREATE POWER RAIL AND VIA
######################################################################
preroute_standard_cells -nets {VDD VSS} -connect horizontal

######################################################################
# 5. POWERPLAN CHECKS
######################################################################
echo "=================================================="
echo "          PNS CHECKS                              "
echo "=================================================="
verify_pg_nets

######################################################################
# 6. CREATE ROUTING BLOCKAGE
######################################################################
set core_bbox [get_attribute [get_core_area] bbox]
set c_llx [lindex [lindex $core_bbox 0] 0]
set c_lly [lindex [lindex $core_bbox 0] 1]
set c_urx [lindex [lindex $core_bbox 1] 0]
set c_ury [lindex [lindex $core_bbox 1] 1]

set d_llx 0.0; set d_lly 0.0
set d_urx [expr {$c_urx + 8.36}]; set d_ury [expr {$c_ury + 8.40}]

set boundaries [list \
    "LEFT"   [list [list $d_llx $d_lly] [list $c_llx $d_ury]] \
    "RIGHT"  [list [list $c_urx $d_lly] [list $d_urx $d_ury]] \
    "BOTTOM" [list [list $c_llx $d_lly] [list $c_urx [expr {$c_lly - 1.0}]]] \
    "TOP"    [list [list $c_llx [expr {$c_ury + 1.0}]] [list $c_urx $d_ury]] \
]


foreach {name bbox} $boundaries {
        create_routing_blockage -bbox $bbox \
                                -layers {metal1Blockage metal2Blockage metal3Blockage metal4Blockage metal5Blockage metal6Blockage metal7Blockage metal8Blockage}
}

######################################################################
# 7. SAVE
######################################################################
save_mw_cel -as 02_powerplan
close_mw_lib
exit
