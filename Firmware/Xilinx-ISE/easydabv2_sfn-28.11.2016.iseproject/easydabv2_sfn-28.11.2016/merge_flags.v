`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:22:01 09/08/2016 
// Design Name: 
// Module Name:    merge_flags 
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
module merge_flags(
    input [3:0] dab_flags,
    input gps_flags0,
    input [2:0] gps_flags,
    output [7:0] out_flags
    );

assign out_flags = {gps_flags, gps_flags0, dab_flags};

endmodule
