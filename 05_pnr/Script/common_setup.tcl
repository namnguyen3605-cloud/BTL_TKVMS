# Thư viện Logic (Timing/Power)
set_app_var search_path "/home/hoangtrang/Desktop/icc_lab/logical_lib"
set_app_var target_library "NangateOpenCellLibrary_typical.db"
set_app_var link_library "* $target_library"

# Thư viện Vật lý (Milkyway)
set tech_file        "/home/hoangtrang/Desktop/icc_lab/tech/NangateOpenCellLibrary.tf"
set mw_ref_lib       {/home/hoangtrang/Desktop/icc_lab/physical_lib/NangateOpenCellLibrary \
                      /home/hoangtrang/Desktop/icc_lab/physical_lib/RF_2P_ADV64_16 \
                      /home/hoangtrang/Desktop/icc_lab/physical_lib/tpz}
set mw_design_lib    "Booth_Multiplier_top.mw"

# Các file dữ liệu nguồn
set netlist_file     "./../04_synth/report/lab_synth.netlist.v"
set top_module       "Booth_Multiplier"
set sdc_file         "./../04_synth/report/report.sdc"
set upf_file         "Script/counter.upf"
set_tlu_plus_files		\
	-max_tluplus "/home/hoangtrang/Desktop/icc_lab/tluplus/NangateOpenCellLibrary.tluplus"	\
	-min_tluplus "/home/hoangtrang/Desktop/icc_lab/tluplus/NangateOpenCellLibrary.tluplus" \
	-tech2itf_map "/home/hoangtrang/Desktop/icc_lab/tluplus/NangateOpenCellLibrary.map"


