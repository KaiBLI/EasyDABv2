`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:14:35 05/19/2016 
// Design Name: 
// Module Name:    pps_sync 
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
module pps_sync(
	input clk,
	input rst_n,
	input pps,
	output reg pps_s
    );


//1PPS sync
always @(posedge clk or negedge rst_n)
begin
	if(~rst_n)
		pps_s <= 1'b0;
	else
		pps_s <= pps;
end

endmodule
