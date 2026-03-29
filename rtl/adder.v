`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2026 22:16:28
// Design Name: 
// Module Name: adder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module adder(input [31:0] r1,
    input [31:0] r2,
    input [31:0] r3,
    input [31:0] r4,
    output [31:0] y1,
    output [31:0] y2
);

assign y1 = r1 + r3;
assign y2 = r2 + r4;



endmodule
