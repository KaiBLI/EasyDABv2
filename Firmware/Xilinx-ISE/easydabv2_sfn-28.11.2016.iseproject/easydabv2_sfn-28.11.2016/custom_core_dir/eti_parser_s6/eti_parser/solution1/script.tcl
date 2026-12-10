############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project eti_parser
set_top eti_parser
add_files eti_parser.cpp
add_files -tb output2.eti
add_files -tb input.eti
add_files -tb eti_parser_test.cpp
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./eti_parser/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -trace_level none -rtl verilog -tool auto
export_design -evaluate verilog -format pcore -use_netlist top
