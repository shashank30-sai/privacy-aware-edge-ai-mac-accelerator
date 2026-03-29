`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2026 23:54:51
// Design Name: 
// Module Name: top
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


module top(
    input clk,
    input reset,

    input [15:0] x1,
    input [15:0] x2,

    input [15:0] w1,
    input [15:0] w2,
    input [15:0] w3,
    input [15:0] w4,

    input [31:0] key,

    output [31:0] encrypted_y1,
    output [31:0] encrypted_y2
);

wire [15:0] x1_reg;
wire [15:0] x2_reg;

wire [31:0] r1,r2,r3,r4;
wire [31:0] y1,y2;
wire [31:0] y1_pipe,y2_pipe;


// Input registers
input_register R1(
    .clk(clk),
    .reset(reset),
    .data_in(x1),
    .data_out(x1_reg)
);

input_register R2(
    .clk(clk),
    .reset(reset),
    .data_in(x2),
    .data_out(x2_reg)
);


// MAC Array
mac_array MAC_ARRAY(
    .clk(clk),
    .reset(reset),

    .a1(x1_reg),
    .a2(x2_reg),

    .b1(w1),
    .b2(w2),
    .b3(w3),  
    .b4(w4),
    

    .r1(r1),
    .r2(r2),
    .r3(r3),
    .r4(r4)
);


// Adder stage
adder ADD(
    .r1(r1),
    .r2(r2),
    .r3(r3),
    .r4(r4),

    .y1(y1),
    .y2(y2)
);


// Pipeline register
pipeline_register PIPE(
    .clk(clk),
    .reset(reset),

    .y1_in(y1),
    .y2_in(y2),

    .y1_out(y1_pipe),
    .y2_out(y2_pipe)
);


// Encryption stage
encrypt ENC1(
    .data_in(y1_pipe),
    .key(key),
    .encrypted_out(encrypted_y1)
);

encrypt ENC2(
    .data_in(y2_pipe),
    .key(key),
    .encrypted_out(encrypted_y2)
);


endmodule
