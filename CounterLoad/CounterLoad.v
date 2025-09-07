`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    07:34:41 09/06/2025 
// Design Name: 
// Module Name:    CounterLoad 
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
module CounterLoad(
	input clk, rs, ud, pause, load,
	input [3:0]d,
	output [3:0]q
    );
wire clk1,ud1;

Counter4bitdem counter(clk1, rs, ud, load, d, q);
FFT tff0(1'b1, rs, ud, ud1);
FFT tff1(1'b1, rs, pause, clk_gate);
and(clk1,clk,~clk_gate);
endmodule
