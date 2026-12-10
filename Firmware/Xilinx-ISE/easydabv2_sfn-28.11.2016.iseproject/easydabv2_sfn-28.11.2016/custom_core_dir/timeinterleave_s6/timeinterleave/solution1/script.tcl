############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project timeinterleave
set_top timeinterleave
add_files timeinterleave.cpp
add_files -tb timeinterleave_test.cpp
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./timeinterleave/solution1/directives.tcl"
csim_design -ldflags {-lusb-1.0}
csynth_design
cosim_design -ldflags {-lusb-1.0} -trace_level none -rtl verilog -tool auto
export_design -evaluate verilog -format pcore -use_netlist top
