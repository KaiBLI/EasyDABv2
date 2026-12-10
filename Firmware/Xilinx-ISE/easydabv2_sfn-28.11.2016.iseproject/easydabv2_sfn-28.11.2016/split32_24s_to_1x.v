`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:11:07 01/06/2016 
// Design Name: 
// Module Name:    split32_24s_to_1x 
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
module split24_20s_to_1x(
    input [23:0] in_data,
    output d20,
    output d19,
	 output d18,
	 output d17
    );

assign d20 = in_data[20];
assign d19 = in_data[19];
assign d18 = in_data[18];
assign d17 = in_data[17];

endmodule
