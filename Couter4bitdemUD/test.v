`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   06:42:47 08/31/2025
// Design Name:   Counter4bitdem
// Module Name:   /home/ise/study/Couter4bitdemUD/test.v
// Project Name:  Couter4bitdemUD
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Counter4bitdem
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
	reg ud;

	// Outputs
	wire [3:0] q;

	// Instantiate the Unit Under Test (UUT)
	Counter4bitdem uut (
		.clk(clk), 
		.rs(rs), 
		.ud(ud), 
		.q(q)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		rs = 0;
		ud = 0;

		// Wait 100 ns for global reset to finish
		#10;
		rs =1;
		#20;
		rs=0;
		#200;
		ud=1;
		
        
		// Add stimulus here

	end
	always
	begin
	#10;
	clk=~clk;
	end
      
endmodule

