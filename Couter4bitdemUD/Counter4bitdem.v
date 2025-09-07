`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    06:40:18 08/31/2025 
// Design Name: 
// Module Name:    Counter4bitdem 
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
module Counter4bitdem(
    input clk, rs, ud, ld,
	 input [3:0]d,
    output [3:0] q
);
    wire [3:0] r_next;
    reg  [3:0] r_reg;

    always @(posedge clk, posedge rs,posedge ld)
        if (rs)  r_reg <= 0;
		  else if (ld) r_reg <=d;
        else     r_reg <= r_next;

    // ud=0: đếm lên; ud=1: đếm xuống
    assign r_next = (ud==0) ? r_reg + 1 : r_reg - 1;
    assign q = r_reg;
endmodule

