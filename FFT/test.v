`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   08:02:47 08/31/2025
// Design Name:   AutoCounter
// Module Name:   /home/ise/study/FFT/test.v
// Project Name:  FFT
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: AutoCounter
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
	wire [3:0] Q;

	// Instantiate the Unit Under Test (UUT)
	AutoCounter uut (
		.clk(clk), 
		.rs(rs), 
		.Q(Q)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		rs = 0;

		// Wait 100 ns for global reset to finish
		#10;
      rs=1;
		#20;
		rs=0;
		#100;
		// Add stimulus here

	end
 always
begin
#10;
clk=~clk;
end 
endmodule

