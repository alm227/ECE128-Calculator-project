`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 08:51:18 PM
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



module top #(
    parameter REFRESH_BITS = 18
)(
    input wire clk,
    input wire btnC,
    input wire [10:0] sw,
    output wire [6:0] seg,
    output wire [3:0] an,
    output wire [7:0] led,
    output wire dp
);

wire [3:0] a;
wire [3:0] b;
wire [2:0] op;
wire [7:0] result;
wire [15:0] bcd;
wire negative;
wire error;

assign a = sw[3:0];
assign b = sw[7:4];
assign op = sw[10:8];

assign led = result;
assign dp = 1'b1;

calculator calc(
    .a(a),
    .b(b),
    .op(op),
    .result(result),
    .negative(negative),
    .error(error)
);

bin2bcd converter(
    .binary(result),
    .bcd(bcd)
);

display_driver #(
    .REFRESH_BITS(REFRESH_BITS)
) display(
    .clk(clk),
    .reset(btnC),
    .bcd(bcd),
    .negative(negative),
    .error(error),
    .seg(seg),
    .an(an)
);

endmodule
