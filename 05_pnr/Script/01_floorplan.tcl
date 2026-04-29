#####################################################################
# 1. LOAD ENVIRONMENT VARIABLES & DATA FROM INIT STEP
######################################################################
# Directories and Library
source ./Script/common_setup.tcl

# Open database
open_mw_lib $mw_design_lib
open_mw_cel 00_init_design

#####################################################################
# 2. REMOVE EXISTED FLOORPLAN
######################################################################
remove_placement_blockage *
remove_routing_blockage *

######################################################################
# 3. CREATE CORE AREA
######################################################################
create_floorplan -core_utilization 0.7 -core_aspect_ratio 1.0 \
                     -left_io2core 8.36      -bottom_io2core 8.40 \
                     -right_io2core 8.36     -top_io2core 8.40

#####################################################################
# 4. CREATE PORT
######################################################################
set signal_width 0.14

set_pin_physical_constraints -side 4 -layers "metal4" \
-width $signal_width -depth $signal_width [get_ports *]

set my_clk_port "clk" 

if {[sizeof_collection [get_ports -quiet $my_clk_port]] > 0} {
    set_pin_physical_constraints -side 4 -pin_name $my_clk_port \
                                 -layers "metal4" \
                                 -width 0.28 -depth 0.28 \
                                 -pin_spacing 2 
} else {
echo "WARNING: Port $my_clk_port not found, skipping specific clk constraints."
}

place_fp_pins -block_level

#####################################################################
# 5. CREATE BLOCKAGE FOR BOUNDARY REGION
######################################################################
set core_bbox [get_attribute [get_core_area] bbox]

set c_llx [lindex [lindex $core_bbox 0] 0]
set c_lly [lindex [lindex $core_bbox 0] 1]
set c_urx [lindex [lindex $core_bbox 1] 0]
set c_ury [lindex [lindex $core_bbox 1] 1]

set d_llx 0.0
set d_lly 0.0

set d_urx [expr {$c_urx + 8.36}]
set d_ury [expr {$c_ury + 8.40}]

set boundaries [list \
    "LEFT"   [list [list $d_llx $d_lly] [list $c_llx $d_ury]] \
    "RIGHT"  [list [list $c_urx $d_lly] [list $d_urx $d_ury]] \
    "BOTTOM" [list [list $c_llx $d_lly] [list $c_urx $c_lly]] \
    "TOP"    [list [list $c_llx $c_ury] [list $c_urx $d_ury]] \
]

foreach {name bbox} $boundaries {
    create_placement_blockage -bbox $bbox -type hard -name "PB_BOUNDARY_${name}"
}

######################################################################
# 6. SAVE STEP
######################################################################
save_mw_cel -as 01_floorplan
close_mw_lib
exit
