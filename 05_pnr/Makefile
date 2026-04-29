######################################################################
# ICC FLOW MAKEFILE
######################################################################
# ----- Directory -----
SCRIPT_DIR = Script
LOG_DIR    = Log

# ----- Scripts -----
ICC_INIT_SCRIPT = $(SCRIPT_DIR)/00_init_design.tcl
ICC_FP_SCRIPT = $(SCRIPT_DIR)/01_floorplan.tcl
ICC_PNS_SCRIPT = $(SCRIPT_DIR)/02_powerplan.tcl
ICC_PL_SCRIPT = $(SCRIPT_DIR)/03_placement.tcl
ICC_CTS_SCRIPT = $(SCRIPT_DIR)/04_cts.tcl
ICC_ROUTE_SCRIPT = $(SCRIPT_DIR)/05_route.tcl
ICC_ECO_SCRIPT = $(SCRIPT_DIR)/06_eco.tcl

# ----- Tools -----
ICC_SHELL = icc_shell -f

.PHONY: all init floorplan powerplan placement cts route gui clean

######################################################################
# Default target
######################################################################
all: init floorplan powerplan placement cts route

######################################################################
# Phase 1 : Init Design (ICC)
######################################################################
init:
	@echo "------------------------------------------------------------"
	@echo "Phase 1: ICC Design Initialization"
	@echo "------------------------------------------------------------"
	mkdir -p $(LOG_DIR)
	$(ICC_SHELL) $(ICC_INIT_SCRIPT) | tee $(LOG_DIR)/00_init_design.log
	@echo "------------------------------------------------------------"

#####################################################################
# Phase 2 : Floorplan (ICC)
######################################################################
floorplan:
	@echo "------------------------------------------------------------"
	@echo "Phase 2: ICC Floorplan"
	@echo "------------------------------------------------------------"
	mkdir -p $(LOG_DIR)
	$(ICC_SHELL) $(ICC_FP_SCRIPT) | tee $(LOG_DIR)/01_floorplan.log
	@echo "------------------------------------------------------------"

#####################################################################
# Phase 3 : Powerplan (ICC)
######################################################################
powerplan:
	@echo "------------------------------------------------------------"
	@echo "Phase 3: ICC Power Network Synthesis"
	@echo "------------------------------------------------------------"
	mkdir -p $(LOG_DIR)
	$(ICC_SHELL) $(ICC_PNS_SCRIPT) | tee $(LOG_DIR)/02_powerplan.log

#####################################################################
# Phase 4 : Placement (ICC)
######################################################################
placement:
	@echo "------------------------------------------------------------"
	@echo "Phase 4: ICC Placement"
	@echo "------------------------------------------------------------"
	mkdir -p $(LOG_DIR)
	$(ICC_SHELL) $(ICC_PL_SCRIPT) | tee $(LOG_DIR)/03_placement.log

#####################################################################
# Phase 5 : CTS (ICC)
######################################################################
cts:
	@echo "------------------------------------------------------------"
	@echo "Phase 5: ICC CTS"
	@echo "------------------------------------------------------------"
	mkdir -p $(LOG_DIR)
	$(ICC_SHELL) $(ICC_CTS_SCRIPT) | tee $(LOG_DIR)/04_cts.log

#####################################################################
# Phase 6 : ROUTE (ICC)
######################################################################
route:
	@echo "------------------------------------------------------------"
	@echo "Phase 6: ICC ROUTE"
	@echo "------------------------------------------------------------"
	mkdir -p $(LOG_DIR)
	$(ICC_SHELL) $(ICC_ROUTE_SCRIPT) | tee $(LOG_DIR)/05_route.log

#####################################################################
# Phase 7 : ECO (ICC)
######################################################################
eco:
	@echo "------------------------------------------------------------"
	@echo "Phase 7: ICC ECO"
	@echo "------------------------------------------------------------"
	mkdir -p $(LOG_DIR)
	$(ICC_SHELL) $(ICC_ECO_SCRIPT) | tee $(LOG_DIR)/06_eco.log

#####################################################################
# Open GUI (present Phase)
######################################################################
gui:
	@echo "Opening ICC GUI..."
	icc_shell -gui -x "open_mw_lib Booth_Multiplier_top.mw; open_mw_cel 05_route"

#####################################################################
# Clean
######################################################################
clean:
	@echo "Cleaning project files..."
	rm -rf Booth_Multiplier_top.mw
	rm -rf $(LOG_DIR)/*
	rm -f icc_shell_command.log filenames*.log default.svf Milkyway.log*
	@echo "Clean completed."


