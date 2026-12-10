`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:53:47 09/05/2016 
// Design Name: 
// Module Name:    iobus8 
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
module iobus8(
    input [7:0] i,
    input t,
    output [7:0] o,
    inout [7:0] io
    );
wire t;
wire [7:0] i;
wire [7:0] o;
wire [7:0] io;
   (* IOSTANDARD = "DEFAULT" *) (* SLEW = "SLOW" *) (* DRIVE = "12" *)
	(* IBUF_DELAY_VALUE = "0" *) (* IFD_DELAY_VALUE = "AUTO" *)
   IOBUF  bit0 (.I(i[0]), .T(t), .O(o[0]), .IO(io[0]));

   (* IOSTANDARD = "DEFAULT" *) (* SLEW = "SLOW" *) (* DRIVE = "12" *)
	(* IBUF_DELAY_VALUE = "0" *) (* IFD_DELAY_VALUE = "AUTO" *)
   IOBUF  bit1 (.I(i[1]), .T(t), .O(o[1]), .IO(io[1]));

   (* IOSTANDARD = "DEFAULT" *) (* SLEW = "SLOW" *) (* DRIVE = "12" *)
	(* IBUF_DELAY_VALUE = "0" *) (* IFD_DELAY_VALUE = "AUTO" *)
   IOBUF  bit2 (.I(i[2]), .T(t), .O(o[2]), .IO(io[2]));

   (* IOSTANDARD = "DEFAULT" *) (* SLEW = "SLOW" *) (* DRIVE = "12" *)
	(* IBUF_DELAY_VALUE = "0" *) (* IFD_DELAY_VALUE = "AUTO" *)
   IOBUF  bit3 (.I(i[3]), .T(t), .O(o[3]), .IO(io[3]));

   (* IOSTANDARD = "DEFAULT" *) (* SLEW = "SLOW" *) (* DRIVE = "12" *)
	(* IBUF_DELAY_VALUE = "0" *) (* IFD_DELAY_VALUE = "AUTO" *)
   IOBUF  bit4 (.I(i[4]), .T(t), .O(o[4]), .IO(io[4]));

   (* IOSTANDARD = "DEFAULT" *) (* SLEW = "SLOW" *) (* DRIVE = "12" *)
	(* IBUF_DELAY_VALUE = "0" *) (* IFD_DELAY_VALUE = "AUTO" *)
   IOBUF  bit5 (.I(i[5]), .T(t), .O(o[5]), .IO(io[5]));

   (* IOSTANDARD = "DEFAULT" *) (* SLEW = "SLOW" *) (* DRIVE = "12" *)
	(* IBUF_DELAY_VALUE = "0" *) (* IFD_DELAY_VALUE = "AUTO" *)
   IOBUF  bit6 (.I(i[6]), .T(t), .O(o[6]), .IO(io[6]));

   (* IOSTANDARD = "DEFAULT" *) (* SLEW = "SLOW" *) (* DRIVE = "12" *)
	(* IBUF_DELAY_VALUE = "0" *) (* IFD_DELAY_VALUE = "AUTO" *)
   IOBUF  bit7 (.I(i[7]), .T(t), .O(o[7]), .IO(io[7]));

endmodule
