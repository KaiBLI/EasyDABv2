`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:11:07 09/08/2016 
// Design Name: 
// Module Name:    flags_merge 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module flags_merge(
    input [3:0] proc_flags,
    input gps_flag0,
	 input gps_osc_ok,
    input status_flag0,
	 input sram_found_n,
    output [7:0] flags
    );

assign flags = {~sram_found_n, status_flag0, gps_osc_ok, gps_flag0, proc_flags};
endmodule
