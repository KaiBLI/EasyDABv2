`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:55:30 05/27/2016 
// Design Name: 
// Module Name:    bus_36_to_40 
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
module bus_36_to_40(
    input [35:0] din,
    output [39:0] dout
    );

assign dout = din[35:0];

endmodule
