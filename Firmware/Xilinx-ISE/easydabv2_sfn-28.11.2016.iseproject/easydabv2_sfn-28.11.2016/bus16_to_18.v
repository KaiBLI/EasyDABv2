`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:02:38 05/24/2016 
// Design Name: 
// Module Name:    bus16_to_18 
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
module bus16_to_18(
    input [15:0] data_in,
    output [17:0] data_out
    );

//LOGIC OK:
assign data_out = {data_in[15:0], data_in[0], data_in[0]};
endmodule
