`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   07:44:42 09/06/2025
// Design Name:   CounterLoad
// Module Name:   /home/ise/study/CounterLoad/test.v
// Project Name:  CounterLoad
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: CounterLoad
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
	reg pause;
	reg load;
	reg [3:0] d;

	// Outputs
	wire [3:0] q;

	// Instantiate the Unit Under Test (UUT)
	CounterLoad uut (
		.clk(clk), 
		.rs(rs), 
		.ud(ud), 
		.pause(pause), 
		.load(load), 
		.d(d), 
		.q(q)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		rs = 0;
		ud = 0;
		pause = 0;
		load = 0;
		d = 9;

		// Wait 100 ns for global reset to finish
		#10;
		rs=1;
		#10;
		rs=0;
		
		#100;
		pause=1;
		#10;
		pause=0;
		#50;
		pause=1;
		#10;
		pause=0;
        
		#100;
		ud=1;
		#10;
		ud=0;
		
		#100;
		load=1;
		#10;
		load=0;
		// Add stimulus here

	end
	always
	begin
	#10;
	clk=~clk;
	end
      
endmodule

