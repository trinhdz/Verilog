`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:31:53 09/06/2025 
// Design Name: 
// Module Name:    ClockDivision 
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
module ClockDivision(
input clk,
output [3:0]clko
    );

ClockDiv #(50000) cd0(clk,clko[0]);
ClockDiv #(25000) cd1(clk,clko[1]);
ClockDiv #(125000) cd2(clk,clko[2]);
ClockDiv #(10000) cd3(clk,clko[3]);
endmodule
