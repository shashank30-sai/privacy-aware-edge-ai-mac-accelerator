`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2026 18:10:35
// Design Name: 
// Module Name: input_register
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


module input_register( input clk,
    input reset,
    input [15:0] data_in,
    output reg [15:0] data_out
);

always @(posedge clk or posedge reset)
begin
    if (reset)
        data_out <= 16'b00000000;   // reset output
    else
        data_out <= data_in;       // store input at clock edge
end

endmodule


