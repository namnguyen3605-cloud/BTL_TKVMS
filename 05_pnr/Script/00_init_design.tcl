######################################################################
# 1. LOAD ENVIRONMENT VARIABLES AND DATA
#######################################################################
# Directories and Library
source ./Script/common_setup.tcl

######################################################################
# 2. Init MILKYWAY DESIGN LIBRARY
######################################################################
if {[file exists $mw_design_lib]} {
    sh rm -rf $mw_design_lib
}

create_mw_lib -technology $tech_file \
              -mw_reference_library $mw_ref_lib \
              $mw_design_lib

open_mw_lib $mw_design_lib

######################################################################
# 3. IMPORT NETLIST
######################################################################
import_designs $netlist_file \
               -format verilog \
               -top $top_module

link

######################################################################
# 4. UPF
######################################################################
reset_upf
load_upf $upf_file

######################################################################
# 5. PG CONNECTION
######################################################################
derive_pg_connection -power_net VDD -power_pin VDD \
                     -ground_net VSS -ground_pin VSS

derive_pg_connection -tie

set_voltage 1.1 -object_list VDD
set_voltage 0.0 -object_list VSS

######################################################################
# 6. LOAD SDC
######################################################################
read_sdc $sdc_file

######################################################################
# 7. SANITY CHECK
######################################################################
check_timing
check_mv_design

save_mw_cel -as 00_init_design
close_mw_lib
exit

