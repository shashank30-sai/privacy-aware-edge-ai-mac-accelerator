
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.03.2026 14:06:26
// Design Name: 
// Module Name: tb_top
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


module tb_top;
reg clk;
reg reset;

reg [15:0] x1;
reg [15:0] x2;

reg [15:0] w1;
reg [15:0] w2;
reg [15:0] w3;
reg [15:0] w4;

reg [31:0] key;

wire [31:0] encrypted_y1;
wire [31:0] encrypted_y2;


// Instantiate top module
top DUT (
    .clk(clk),
    .reset(reset),

    .x1(x1),
    .x2(x2),

    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),

    .key(key),

    .encrypted_y1(encrypted_y1),
    .encrypted_y2(encrypted_y2)
);


// Clock generation
always #5 clk = ~clk;


// Test sequence
initial begin

    clk = 0;
    reset = 1;

    #10 reset = 0;

    // Input values
    x1 = 2;
    x2 = 3;

    // Weights
    w1 = 1;
    w2 = 2;
    w3 = 1;
    w4 = 3;

    // Encryption key
    key = 15;

    #300;

    $finish;

end

initial begin
    $monitor("Time=%0t | x1=%d x2=%d | enc_y1=%d enc_y2=%d",
              $time, x1, x2, encrypted_y1, encrypted_y2);
end
endmodule
