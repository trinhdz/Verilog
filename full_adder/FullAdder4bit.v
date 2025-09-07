`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    07:04:22 08/30/2025 
// Design Name: 
// Module Name:    FullAdder4bit 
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
module FullAdder4bit(
input [3:0] A,B,
output [4:0] S
    );
wire c0,c1,c2;
fulladder1bit f1(A[0],B[0],1'b0,S[0],c0);
fulladder1bit f2(A[1],B[1],c0,S[1],c1);
fulladder1bit f3(A[2],B[2],c1,S[2],c2);
fulladder1bit f4(A[3],B[3],c2,S[3],S[4]);
endmodule
