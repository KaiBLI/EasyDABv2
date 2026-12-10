`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:11:26 11/02/2016 
// Design Name: 
// Module Name:    constTII 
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
module constTII(
    output [12:0] cval
    );

//pattern: 0b01110010 => 0x72 bitreverse
assign cval = {5'd14, 8'b0100_1110};
endmodule
