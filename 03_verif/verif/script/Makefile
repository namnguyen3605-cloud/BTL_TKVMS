all: clean analysis_rtl analysis_ben runsim # Chạy lần lượt các target khác

analysis_rtl:
	# -work lab_rtl: Chỉ định vị trí trả kết quả compile
	# -f .../rtl.f: Chỉ định vị trí đọc file flist
	vlogan -full64 -sverilog -work lab_rtl +v2k -f $(WORKAREA)/03_verif/verif/script/rtl.f \
	-l $(WORKAREA)/03_verif/sim_result/rtl_vlog.log +define+VCS

analysis_ben:
	vlogan -full64 -sverilog -work lab_ben +v2k -timescale=1ns/1ps -f $(WORKAREA)/03_verif/verif/script/ben.f \
	-l $(WORKAREA)/03_verif/sim_result/ben_vlog.log \
	+define+VCS \
	+define+LOG_DIR=$(WORKAREA)/03_verif/sim_result/

runsim:
	# -R: Chạy mô phỏng sau elab
	# Dòng chứa -f và testtop.v: Vị trí đọc flist và testtop cho elab
	vcs -sverilog +vcs+dumpvars -full64 +v2k -R -debug_access+r+w +no_notifier +notimingcheck +nospecify \
	-f $(WORKAREA)/03_verif/verif/script/rtl.f \
	$(WORKAREA)/03_verif/verif/sv/Booth_Multiplier_Testbench.sv \
	-l $(WORKAREA)/03_verif/sim_result/sim.log

clean:
	rm -rf work
