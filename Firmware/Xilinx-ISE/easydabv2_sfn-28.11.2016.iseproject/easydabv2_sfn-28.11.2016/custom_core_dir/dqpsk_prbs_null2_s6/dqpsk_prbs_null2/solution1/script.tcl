############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project dqpsk_prbs_null2
set_top dqpsk_modulator
add_files dqpsk_prbs_null2.cpp
add_files -tb dqpsk_prbs_null2_test.cpp
add_files -tb dqpsk_prbs_null_test_values.cpp
add_files -tb dqpsk_prbs_null_test_values.h
add_files -tb input_diffmod.dat
add_files -tb output.golden.dat
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./dqpsk_prbs_null2/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -trace_level none -rtl verilog -tool auto
export_design -evaluate verilog -format pcore -use_netlist top
