`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:24:19 08/30/2025 
// Design Name: 
// Module Name:    Mux4to1 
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
module Mux4to1(
input [3:0]I,
input [1:0]S,
output reg Y
    );
always @(I,S)
case (S)
	0: Y=I[0];
	1: Y=I[1];
	2: Y=I[2];
	default: Y=I[3];
endcase

endmodule
