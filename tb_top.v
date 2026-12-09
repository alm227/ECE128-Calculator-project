`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 08:52:52 PM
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
reg btnC;
reg [10:0] sw;

wire [6:0] seg;
wire [3:0] an;
wire [7:0] led;
wire dp;

integer i;

top #(
    .REFRESH_BITS(2)
) uut(
    .clk(clk),
    .btnC(btnC),
    .sw(sw),
    .seg(seg),
    .an(an),
    .led(led),
    .dp(dp)
);

initial clk = 0;

always #5 clk = ~clk;

initial begin

    btnC = 1;
    sw = 0;

    #100;
    btnC = 0;

    // Test all eight operations
    for (i = 0; i < 8; i = i + 1) begin
        sw[3:0] = 4'd9;
        sw[7:4] = 4'd3;
        sw[10:8] = i;
        #400;
    end

    // Negative subtraction
    sw = {3'b001, 4'd9, 4'd3};
    #400;

    // Division by zero
    sw = {3'b011, 4'd0, 4'd9};
    #400;

    // Maximum multiplication
    sw = {3'b010, 4'd15, 4'd15};
    #400;

    $finish;

end

endmodule
