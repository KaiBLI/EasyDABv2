############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project qpsk_mapper_freq_interleaver
set_top map_interleave
add_files map_interleave.cpp
add_files -tb map_interleave_test.cpp
add_files -tb input_qpsk.dat
add_files -tb input_diffmod.dat
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./qpsk_mapper_freq_interleaver/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -trace_level none -rtl verilog -tool auto
export_design -evaluate verilog -format pcore -use_netlist top
