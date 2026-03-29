`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2026 22:56:48
// Design Name: 
// Module Name: pipeline_register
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


module pipeline_register( input clk,
    input reset,

    input  [31:0] y1_in,
    input  [31:0] y2_in,

    output reg [31:0] y1_out,
    output reg [31:0] y2_out
);

always @(posedge clk or posedge reset)
begin
    if (reset) begin
        y1_out <= 32'b0;
        y2_out <= 32'b0;
    end
    else begin
        y1_out <= y1_in;
        y2_out <= y2_in;
    end
end

endmodule
