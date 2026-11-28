# Toolchain
VERILATOR  = verilator
TOP_MODULE ?= tb_full_adder
BUILD_DIR  = obj_dir
SIM_BIN    = $(BUILD_DIR)/V$(TOP_MODULE)

# Source files
RTL_SRCS ?= rtl/full_adder.sv
TB_SRCS  ?= tb/tb_full_adder.sv

# Verilator flags
# --binary:  Compile and build executable directly (Verilator 5+)
# --timing:  Enable SystemVerilog delays (#10, etc.) in testbenches
# --trace:   Enable VCD waveform dumping
# -Wall:     Enable all lint warnings (fails build on warnings)
VFLAGS = --binary --timing --trace --assert -Wall -Wno-DECLFILENAME \
		 -Wno-UNUSEDSIGNAL \
         --top-module $(TOP_MODULE) \
         --Mdir $(BUILD_DIR)

.PHONY: all build test clean

all: test

build: $(SIM_BIN)

$(SIM_BIN): $(RTL_SRCS) $(TB_SRCS)
	$(VERILATOR) $(VFLAGS) $(RTL_SRCS) $(TB_SRCS)

test: build
	./$(SIM_BIN)

clean:
	rm -rf $(BUILD_DIR) *.vcd
