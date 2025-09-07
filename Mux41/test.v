`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   10:28:45 08/30/2025
// Design Name:   Mux4to1
// Module Name:   /home/ise/Mux41/test.v
// Project Name:  Mux41
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Mux4to1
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
	reg [3:0] I;
	reg [1:0] S;

	// Outputs
	wire Y;

	// Instantiate the Unit Under Test (UUT)
	Mux4to1 uut (
		.I(I), 
		.S(S), 
		.Y(Y)
	);

	initial begin
		// Initialize Inputs
		I = 0;
		S = 0;

		// Wait 100 ns for global reset to finish
		#100;
       S=1;
		#100;
		 S=3;
		#100;
		 S=2;
		#100;
		 S=0;
		#100;
		// Add stimulus here
		end
always
begin
	I=I+1;
	#10;
end
      
endmodule

