`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 08:49:55 PM
// Design Name: 
// Module Name: calculator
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



module calculator(
    input wire [3:0] a,
    input wire [3:0] b,
    input wire [2:0] op,
    output reg [7:0] result,
    output reg negative,
    output reg error
);

always @(*) begin
    result = 0;
    negative = 0;
    error = 0;

    case (op)
        3'b000: result = a + b;

        3'b001: begin
            if (a >= b)
                result = a - b;
            else begin
                result = b - a;
                negative = 1;
            end
        end

        3'b010: result = a * b;

        3'b011: begin
            if (b != 0)
                result = a / b;
            else begin
                result = 0;
                error = 1;
            end
        end

        3'b100: result = a & b;
        3'b101: result = a | b;
        3'b110: result = a ^ b;
        3'b111: result = {4'b0000, ~a};

        default: result = 0;
    endcase
end

endmodule
