#!/usr/bin/env bash
LIB=$HOME/.volare_ol/volare/sky130/versions/0fe599b2afb6708d281543108caf8310912f54af/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
cd $HOME/OpenLaneUser/designs/alu_gds
mkdir -p yosys_exp_sra
yosys -l yosys_exp_sra/synth.log -p "
read_verilog exp_sra.v
synth -top exp_sra -flatten
dfflibmap -liberty $LIB
abc -liberty $LIB
opt_clean
tee -o yosys_exp_sra/stat.rpt stat -liberty $LIB
write_verilog -noattr yosys_exp_sra/alu_top_netlist.v
"#!/usr/bin/env bash
LIB=$HOME/.volare_ol/volare/sky130/versions/0fe599b2afb6708d281543108caf8310912f54af/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
cd $HOME/OpenLaneUser/designs/alu_gds
mkdir -p yosys_exp_sra
yosys -l yosys_exp_sra/synth.log -p "
read_verilog exp_sra.v
synth -top exp_sra -flatten
dfflibmap -liberty $LIB
abc -liberty $LIB
opt_clean
tee -o yosys_exp_sra/stat.rpt stat -liberty $LIB
write_verilog -noattr yosys_exp_sra/alu_top_netlist.v
"
