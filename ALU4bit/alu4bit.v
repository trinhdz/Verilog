`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    01:53:41 09/07/2025 
// Design Name: 
// Module Name:    alu4bit 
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
/////////////////////////////////////////////////////////////////////////////////
module alu4bit(z, a, b, sel);
  input [3:0] a, b;
  input [3:0] sel;
  output reg [3:0] z;

  always @(*) begin
    case(sel)
      4'b0000: z = a + b;   // Cộng
      4'b0001: z = a - b;   // Trừ
      4'b0010: z = b - 1;   // B - 1
      4'b0011: z = a * b;   // Nhân (cắt còn 4 bit)
      4'b0100: z = a & b;   // AND
      4'b0101: z = a | b;   // OR
		4'b0110: z = ~a;      // NOT (bitwise)
      4'b0111: z = a ^ b;   // XOR
      4'b1000: z = a << 1;  // Dịch trái
      4'b1001: z = a >> 1;  // Dịch phải
      4'b1010: z = a + 1;   // Tăng
      4'b1011: z = a - 1;   // Giảm
      4'b1100: z = b;       // Trả về b
      default: z = 4'b0000; // Mặc định
    endcase
  end
endmodule 