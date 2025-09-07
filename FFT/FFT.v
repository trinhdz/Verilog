`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    07:47:29 08/31/2025 
// Design Name: 
// Module Name:    FFT 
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
module FFT (
    input T,        // toggle
    input RS,       // reset async mức cao
    input CLK,      // clock hệ thống
    output reg Q
);
    always @(posedge CLK or posedge RS) begin
        if (RS)
            Q = 0;       // reset về 0
        else
			if(T)
            Q = ~Q;         
                 
    end
endmodule


