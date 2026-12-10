`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:40:53 05/15/2016 
// Design Name: 
// Module Name:    bus32_merge 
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
module bus36_merge(
    input [31:0] din,
	 input [3:0] dest,
    output [35:0] dout
    );

assign dout = {dest, din};
endmodule
