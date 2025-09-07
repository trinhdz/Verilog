`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   10:40:13 09/06/2025
// Design Name:   ClockDivision
// Module Name:   /home/ise/study/clockdivision/test.v
// Project Name:  clockdivision
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: ClockDivision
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

	// Outputs
	wire [3:0] clko;

	// Instantiate the Unit Under Test (UUT)
	ClockDivision uut (
		.clk(clk), 
		.clko(clko)
	);

	initial begin
		// Initialize Inputs
		clk = 0;

		// Wait 100 ns for global reset to finish
		
        
		// Add stimulus here

	end
	always
	begin
	#100;
	clk=~clk;
	end
      
endmodule

