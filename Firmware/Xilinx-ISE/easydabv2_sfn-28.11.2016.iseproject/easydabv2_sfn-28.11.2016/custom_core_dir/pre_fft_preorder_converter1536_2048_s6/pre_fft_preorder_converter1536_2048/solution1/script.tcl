############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project pre_fft_preorder_converter1536_2048
set_top pre_ifft_reord
add_files pre_ifft_reord.cpp
add_files -tb test_numbers.h
add_files -tb pre_ifft_reord_test.cpp
add_files -tb output.golden.dat
add_files -tb input.dat
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./pre_fft_preorder_converter1536_2048/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -trace_level none -rtl verilog -tool auto
export_design -evaluate verilog -format pcore -use_netlist top
