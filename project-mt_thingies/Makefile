# === TOOLCHAIN
GHDL = ghdl
DEPS = ./*.vhdl ./components/*.vhdl ./testbench/*.vhdl
A_FLAGS = --std=08 -fsynopsys
R_FLAGS = --vcd=$(WAVE_F).vcd --wave=$(WAVE_F).ghw 
# --stop-time=1us
#
PNR_ARGS = --freq 100

# === WAVEFORM
GTKWAVE = gtkwave
GTKWAVE_FLAGS = --nomenus
WAVE_F = wave

# === PROJECT
PROJECT = project
TOP_LEVEL= project_topLevel
XDC = $(PROJECT)

# ===== FPGA
FAMILY = artix7
PART = xc7a100tcsg324-1
BOARD = arty_a7_100t
DBPART = $(shell echo ${PART} | sed -e 's/-[0-9]//g')

TB_DIR = ./testbench
TB_SRC = $(wildcard $(TB_DIR)/*.vhdl)
TB_WAVE = $(patsubst $(TB_DIR)/%.vhdl,%.vcd,$(TB_SRC))

TB ?= tb_uart_rx

run:
	$(GHDL) compile $(A_FLAGS) $(DEPS) -r $(TB)

STOP ?=

wave:
	$(GHDL) compile $(A_FLAGS) $(DEPS) -r $(TB) --wave=$(TB).ghw $(STOP)
	$(GTKWAVE) $(TB).ghw

check:
	$(GHDL) compile $(A_FLAGS) $(DEPS) -r tb_baudRate
	$(GHDL) compile $(A_FLAGS) $(DEPS) -r tb_uart_tx
	$(GHDL) compile $(A_FLAGS) $(DEPS) -r tb_uart_msg
	$(GHDL) compile $(A_FLAGS) $(DEPS) -r tb_uart_rx
	$(GHDL) compile $(A_FLAGS) $(DEPS) -r tb_project_topLevel

testbench : $(TB_WAVE)

%.vcd : %.vhdl
	@mkdir -p ./waveform
	@$(GHDL) compile $(A_FLAGS) $(DEPS) -r $* --vcd=./waveform/$@ --stop-time=1us
	@echo "Created waveform for: $*"

%.vhdl :: ./testbench/%.vhdl;

default: simulate	
	$(GHDL) -e --ieee=synopsys --std=08 -fexplicit $(TOP_LEVEL) # elaborate
	$(GHDL) -r --ieee=synopsys --std=08 -fexplicit $(TOP_LEVEL) $(R_FLAGS) # run

simulate:
	$(GHDL) -a $(A_FLAGS) $(DEPS)

waveform: default
	@$(GTKWAVE) $(GTKWAVE_FLAGS) -f $(WAVE_F).vcd

.PHONY: clean
clean:
	-rm -f work-obj93.cf work-obj08.cf
	# -rm -f $(WAVE_F).ghw $(WAVE_F).vcd
	-rm -f *.v
	-rm -f *.json
	-rm -f *.frames
	-rm -f *.fasm

netlist: 
	ghdl -a --std=08 $(DEPS)
	@ghdl --synth --std=08 --out=verilog $(TOP_LEVEL) > $(TOP_LEVEL).v
	yosys -p "read_verilog $(TOP_LEVEL).v; synth_xilinx -flatten -arch xc7 -top $(TOP_LEVEL); write_json $(PROJECT).json"

routing: netlist
	@echo "Attempting routing with nextpnr-xilinx"
	@nextpnr-xilinx \
		--json $(PROJECT).json \
		--xdc $(XDC).xdc \
		--chipdb "$$CHIPDB/$(DBPART).bin" \
		--fasm $(PROJECT).fasm $(PNR_ARGS)
	@echo "Routing successful"


bitstream: routing
	@fasm2frames --part $(PART) \
		--db-root "$$PRJXRAY_DB_DIR/$(FAMILY)" \
		$(PROJECT).fasm > $(PROJECT).frames
	@xc7frames2bit --part-file "$$PRJXRAY_DB_DIR/$(FAMILY)/$(PART)/part.yaml" \
		--part-name $(PART) \
		-frm-file $(PROJECT).frames \
		--output-file $(PROJECT).bit
	@echo "Bitstream successful, flash with 'make flash'"

flash:
	openFPGALoader -b $(BOARD) $(PROJECT).bit
