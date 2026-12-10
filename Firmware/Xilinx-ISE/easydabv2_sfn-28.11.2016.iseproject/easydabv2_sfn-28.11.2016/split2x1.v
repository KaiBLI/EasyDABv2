`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:08:08 08/05/2016 
// Design Name: 
// Module Name:    split2x1 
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
module split2x1(
    input [1:0] in_data,
    output d0,
    output d1
    );
assign d0 = in_data[0];
assign d1 = in_data[1];

endmodule
