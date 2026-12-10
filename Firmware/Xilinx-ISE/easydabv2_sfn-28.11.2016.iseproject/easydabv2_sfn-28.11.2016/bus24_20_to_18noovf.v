`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:53:51 01/08/2016 
// Design Name: 
// Module Name:    bus24_20_to_18noovf 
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
module bus24_20_to_18noovf(
    input [23:0] data_in,
    output [17:0] data_out
    );
//LOGIC OK:
assign data_out = (!data_in[19] && (data_in[18] || data_in[17])) ? 18'b011111111111111111 : 
	               ((data_in[19] && !(data_in[18] && data_in[17])) ? 18'b100000000000000000 : 
data_in[17:0]);
//DUMMY:
//assign data_out = data_in[17:0];

/*
if (data_temp < 20'b11100000000000000000)
	begin
		data_out <= 20'b100000000000000000;
		ovf_neg <= 1'b1;
		ovf_pos <= 1'b0;
	end
else
	if (data_temp > 20'b00011111111111111111)
		begin
			data_out <= 20'b011111111111111111;
			ovf_neg <= 1'b0;
			ovf_pos <= 1'b1;
		end
	else
		begin
			data_out <= data_in[19:0];
			ovf_neg <= 1'b0;
			ovf_pos <= 1'b0;
		end
*/
endmodule
