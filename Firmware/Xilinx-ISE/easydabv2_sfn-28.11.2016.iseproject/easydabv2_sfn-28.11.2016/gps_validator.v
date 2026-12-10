`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:44:59 09/27/2016 
// Design Name: 
// Module Name:    gps_validator 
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
module gps_validator(
    input [43:0] time_in,
    output [43:0] time_out,
    input gps_valid
    );

assign time_out = (gps_valid) ? time_in : 44'hFFFFFF00000;

endmodule
