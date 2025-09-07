`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   08:26:58 09/06/2025
// Design Name:   shift
// Module Name:   /home/ise/study/dich4bit/test.v
// Project Name:  dich4bit
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: shift
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module test;

	// Inputs
	reg data;
	reg clk;
	reg rs;

	// Outputs
	wire [3:0] q;

	// Instantiate the Unit Under Test (UUT)
	shift uut (
		.data(data), 
		.clk(clk), 
		.rs(rs), 
		.q(q)
	);

	initial begin
		// Initialize Inputs
		data = 0;
		clk = 0;
		rs = 0;

		// Wait 100 ns for global reset to finish
		#10;
		rs=1;
		#10;
		rs=0;
		#50;
		data=1;
		#100;
		data=0;
		
		   
		// Add stimulus here

	end
      
		always
		begin
		#10;
		clk=~clk;
		end
endmodule

