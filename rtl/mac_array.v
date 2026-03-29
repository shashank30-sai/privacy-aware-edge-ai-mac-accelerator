`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2026 21:15:17
// Design Name: 
// Module Name: mac_array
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


module mac_array(
input clk,
    input reset,

    input [15:0] a1,    // x1
    input [15:0] a2,    // x2

    input [15:0] b1,    // w1
    input [15:0] b2,    // w2
    input [15:0] b3,    // w3 (ADDED)
    input [15:0] b4,    // w4 (ADDED)

    output [31:0] r1,
    output [31:0] r2,
    output [31:0] r3,
    output [31:0] r4
);

    // Neuron 1 Calculation Part: x1*w1, x1*w2
    mac_unit MAC1 (
        .clk(clk),
        .reset(reset),
        .a(a1),
        .b(b1),
        .c(0),
        .result(r1)
    );

    mac_unit MAC2 (
        .clk(clk),
        .reset(reset),
        .a(a1),
        .b(b2),
        .c(0),
        .result(r2)
    );

    // Neuron 2 Calculation Part: x2*w3, x2*w4
    // FIXED: Changed b inputs to use the new weights
    mac_unit MAC3 (
        .clk(clk),
        .reset(reset),
        .a(a2),
        .b(b3),  // Was b1 before (BUG)
        .c(0),
        .result(r3)
    );

    mac_unit MAC4 (
        .clk(clk),
        .reset(reset),
        .a(a2),
        .b(b4),  // Was b2 before (BUG)
        .c(0),
        .result(r4)
    );



endmodule
