############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project deinterleave_samples
set_top deinterleave_samples
add_files deinterleave_samples.cpp
add_files -tb output_guard_var_gain.dat
add_files -tb output_guard.dat
add_files -tb deinterleave_samples_test.cpp
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./deinterleave_samples/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -trace_level none -rtl vhdl -tool auto
export_design -evaluate verilog -format pcore -use_netlist top
