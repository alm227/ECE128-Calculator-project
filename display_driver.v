`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 08:50:57 PM
// Design Name: 
// Module Name: display_driver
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



module display_driver #(
    parameter REFRESH_BITS = 18
)(
    input wire clk,
    input wire reset,
    input wire [15:0] bcd,
    input wire negative,
    input wire error,
    output reg [6:0] seg,
    output reg [3:0] an
);

reg [REFRESH_BITS+1:0] counter;
reg [3:0] digit;
wire [1:0] scan;

assign scan = counter[REFRESH_BITS+1:REFRESH_BITS];

always @(posedge clk or posedge reset) begin
    if (reset)
        counter <= 0;
    else
        counter <= counter + 1;
end

always @(*) begin
    case (scan)
        2'b00: begin
            an = 4'b1110;
            digit = bcd[3:0];
        end

        2'b01: begin
            an = 4'b1101;
            digit = bcd[7:4];
        end

        2'b10: begin
            an = 4'b1011;
            digit = bcd[11:8];
        end

        2'b11: begin
            an = 4'b0111;
            digit = bcd[15:12];
        end

        default: begin
            an = 4'b1111;
            digit = 0;
        end
    endcase

    case (digit)
        4'd0: seg = 7'b1000000;
        4'd1: seg = 7'b1111001;
        4'd2: seg = 7'b0100100;
        4'd3: seg = 7'b0110000;
        4'd4: seg = 7'b0011001;
        4'd5: seg = 7'b0010010;
        4'd6: seg = 7'b0000010;
        4'd7: seg = 7'b1111000;
        4'd8: seg = 7'b0000000;
        4'd9: seg = 7'b0010000;
        default: seg = 7'b1111111;
    endcase

    if (negative && scan == 2'b11)
        seg = 7'b0111111;

    if (error) begin
        case (scan)
            2'b00: seg = 7'b0101111;
            2'b01: seg = 7'b0101111;
            2'b10: seg = 7'b0000110;
            2'b11: seg = 7'b1111111;
        endcase
    end

    if (reset) begin
        an = 4'b1111;
        seg = 7'b1111111;
    end
end

endmodule
