############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project dab_bytework
set_top dab_bytework
add_files puncturing.cpp
add_files prbs.cpp
add_files eti_parser.cpp
add_files date2time.cpp
add_files dab_bytework.h
add_files dab_bytework.cpp
add_files convolution.cpp
add_files -tb dab_bytework_test.cpp
add_files -tb puncturing_test.cpp
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./dab_bytework/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -trace_level none -rtl verilog -tool auto
export_design -evaluate verilog -format pcore -use_netlist top
