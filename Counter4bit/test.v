`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   02:55:11 08/31/2025
// Design Name:   Counter4bit
// Module Name:   /home/ise/Counter4bit/test.v
// Project Name:  Counter4bit
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Counter4bit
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
	reg clk;
	reg rs;

	// Outputs
	wire [3:0] q;

	// Instantiate the Unit Under Test (UUT)
	Counter4bit uut (
		.clk(clk), 
		.rs(rs), 
		.q(q)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		rs = 0;

		// Wait 100 ns for global reset to finish
		#100 rs=1;
		#20 rs=0;
		// Add stimulus here
      #200 rs=1;
		#20 rs=0;
	end
      
		always 
		begin
		#10;
		clk=~clk;
		end
endmodule


