
# PlanAhead Launch Script for Post-Synthesis floorplanning, created by Project Navigator

create_project -name easydabv2.6144 -dir "/home/tipok/xilinx_dab/easydabv2.8_SFN_2048to6144/planAhead_run_2" -part xc6slx9tqg144-2
set_property design_mode GateLvl [get_property srcset [current_run -impl]]
set_property edif_top_file "/home/tipok/xilinx_dab/easydabv2.8_SFN_2048to6144/easydabv2_6144.ngc" [ get_property srcset [ current_run ] ]
add_files -norecurse { {/home/tipok/xilinx_dab/easydabv2.8_SFN_2048to6144} {ipcore_dir} }
add_files [list {ipcore_dir/fifo_in.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/fir_2048_8000_v6.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/fifo_in_add_1k.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/fir_2048_8000.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/ifft.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/fir_2x.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/fifo_32bit.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/fifo_out_18bit.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/tist_fifo.ncf}] -fileset [get_property constrset [current_run]]
add_files [list {ipcore_dir/fifo_in_add.ncf}] -fileset [get_property constrset [current_run]]
set_property target_constrs_file "easydabv2.ucf" [current_fileset -constrset]
add_files [list {easydabv2.ucf}] -fileset [get_property constrset [current_run]]
link_design
