`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:39:40 05/15/2016 
// Design Name: 
// Module Name:    bus36_split 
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
module bus36_split(
    input [35:0] din,
    output [31:0] dout,
	 output [3:0] dest
    );

assign dout = din[31:0];
assign dest = din[35:32];

endmodule
