############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project bin2num
set_top bin2num
add_files bin2num.cpp
add_files -tb bin2num_test.cpp
add_files -tb bin2num_log.bin
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./bin2num/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -trace_level none -rtl verilog -tool isim
export_design -evaluate verilog -format pcore -use_netlist top
