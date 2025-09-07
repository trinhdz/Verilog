`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    07:50:06 08/31/2025 
// Design Name: 
// Module Name:    AutoCounter 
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
module AutoCounter(
    input clk, rs,
    output [3:0] Q
);
    wire ud, h_lim, l_lim, ckff;

    // Bộ đếm 4-bit: ud=0 đếm lên, ud=1 đếm xuống (đúng theo Counter4bitdem của bạn)
    Counter4bitdem cl(clk, rs, ud, Q);

    // Phát hiện biên
    and(h_lim, Q[0], Q[1], Q[2], Q[3]);   // Q=1111
    nor(l_lim, Q[0], Q[1], Q[2], Q[3]);   // Q=0000
	 // T = 1 khi chạm biên
    or(ckff, h_lim, l_lim);

    // FFT giữ hướng đếm: (T, RS, CLK, Q) => (toggle, rs, clk, ud)
    FFT ff(1'b1, rs, ckff,ud);
endmodule



