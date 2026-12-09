`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 08:52:06 PM
// Design Name: 
// Module Name: tb_calculator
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


module tb_calculator;

reg [3:0] a;
reg [3:0] b;
reg [2:0] op;

wire [7:0] result;
wire negative;
wire error;

calculator uut(
    .a(a),
    .b(b),
    .op(op),
    .result(result),
    .negative(negative),
    .error(error)
);

initial begin

    a = 9;
    b = 3;

    // Addition
    op = 3'b000;
    #20;

    // Subtraction
    op = 3'b001;
    #20;

    // Multiplication
    op = 3'b010;
    #20;

    // Division
    op = 3'b011;
    #20;

    // AND
    op = 3'b100;
    #20;

    // OR
    op = 3'b101;
    #20;

    // XOR
    op = 3'b110;
    #20;

    // NOT
    op = 3'b111;
    #20;

    // Negative subtraction
    a = 3;
    b = 9;
    op = 3'b001;
    #20;

    // Division by zero
    a = 9;
    b = 0;
    op = 3'b011;
    #20;

    // Maximum multiplication
    a = 15;
    b = 15;
    op = 3'b010;
    #20;

    // Maximum addition
    op = 3'b000;
    #20;

    $finish;

end

endmodule
