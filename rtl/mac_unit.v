`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2026 19:59:08
// Design Name: 
// Module Name: mac_unit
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


module mac_unit(input clk,
    input reset,
    input [15:0] a,
    input [15:0] b,
    input [31:0] c,
    output reg [31:0] result
);

always @(posedge clk or posedge reset)
begin
    if (reset)
        result <= 32'b0;
    else
        result <= (a * b) + c;
end

endmodule
