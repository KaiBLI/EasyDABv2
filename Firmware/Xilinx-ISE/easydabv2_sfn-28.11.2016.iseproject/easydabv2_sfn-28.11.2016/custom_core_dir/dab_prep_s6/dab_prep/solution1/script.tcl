############################################################
## This file is generated automatically by Vivado HLS.
## Please DO NOT edit it.
## Copyright (C) 2014 Xilinx Inc. All rights reserved.
############################################################
open_project dab_prep
set_top dab_prep
add_files timeinterleave.cpp
add_files qpsk_mapint.cpp
add_files pre_ifft.cpp
add_files framemux.cpp
add_files dqpsk_mod.cpp
add_files dab_prep.h
add_files dab_prep.cpp
add_files -tb dab_prep_test.cpp
open_solution "solution1"
set_part {xc6slx9tqg144-2}
create_clock -period 100MHz -name default
source "./dab_prep/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -trace_level none -rtl verilog -tool auto
export_design -evaluate verilog -format pcore -use_netlist top
