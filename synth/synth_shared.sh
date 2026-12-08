#!/usr/bin/env bash
LIB=$HOME/.volare_ol/volare/sky130/versions/0fe599b2afb6708d281543108caf8310912f54af/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
cd $HOME/OpenLaneUser/designs/alu_gds
mkdir -p yosys_shared
yosys -l yosys_shared/synth.log -p "
read_verilog src/alu_top.v shared_as_alu.v
synth -top alu_top -flatten
dfflibmap -liberty $LIB
abc -liberty $LIB
opt_clean
tee -o yosys_shared/stat.rpt stat -liberty $LIB
write_verilog -noattr yosys_shared/alu_top_netlist.v
"#!/usr/bin/env bash
LIB=$HOME/.volare_ol/volare/sky130/versions/0fe599b2afb6708d281543108caf8310912f54af/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
cd $HOME/OpenLaneUser/designs/alu_gds
mkdir -p yosys_shared
yosys -l yosys_shared/synth.log -p "
read_verilog src/alu_top.v shared_as_alu.v
synth -top alu_top -flatten
dfflibmap -liberty $LIB
abc -liberty $LIB
opt_clean
tee -o yosys_shared/stat.rpt stat -liberty $LIB
write_verilog -noattr yosys_shared/alu_top_netlist.v
"
