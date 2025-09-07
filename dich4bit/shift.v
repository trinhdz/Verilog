`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    08:22:09 09/06/2025 
// Design Name: 
// Module Name:    shift 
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
module shift(
input data,clk,rs,
output [3:0]q
    );
wire [3:0] r_next;
reg [3:0] r_reg;

always @(posedge clk,posedge rs)
	if (rs)
		r_reg <= 0;
	else 
		r_reg<=r_next;
		
assign r_next = {r_reg[2:0],data};
assign q=r_reg;

endmodule
