`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   02:00:19 09/07/2025
// Design Name:   alu4bit
// Module Name:   /home/ise/study/ALU4bit/test.v
// Project Name:  ALU4bit
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: alu4bit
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
  reg [3:0] a;
  reg [3:0] b;
  reg [3:0] sel;

  // Outputs
  wire [3:0] z;

  // Instantiate the Unit Under Test (UUT)
  alu4bit uut (
    .z(z), 
    .a(a), 
    .b(b), 
    .sel(sel)
  );

  initial begin
    
	 a=1; b=0; sel=4'b0000; #10; // ADD
    a=0; b=1; sel=4'b0001; #10; // SUB
    a=0; b=1; sel=4'b0010; #10; // b-1
    a=2; b=3; sel=4'b0011; #10; // a*b
    a=3; b=1; sel=4'b0100; #10; // a&b
    a=3; b=1; sel=4'b0101; #10; // a|b
    a=4; b=0; sel=4'b0110; #10; // ~a
    a=5; b=2; sel=4'b0111; #10; // a^b
    a=4; b=0; sel=4'b1000; #10; // a<<1
    a=4; b=0; sel=4'b1001; #10; // a>>1
	 a=7; b=0; sel=4'b1010; #10; // a+1
    a=7; b=0; sel=4'b1011; #10; // a-1
    a=0; b=5; sel=4'b1100; #10; // z=b
    
  end

endmodule

