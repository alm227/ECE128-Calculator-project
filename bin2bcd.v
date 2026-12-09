`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 08:50:30 PM
// Design Name: 
// Module Name: bin2bcd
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



module bin2bcd(
    input wire [7:0] binary,
    output reg [15:0] bcd
);

integer i;
integer j;

always @(*) begin
    bcd = 16'b0;

    for (i = 7; i >= 0; i = i - 1) begin
        for (j = 0; j < 4; j = j + 1) begin
            if (bcd[j*4 +: 4] >= 5)
                bcd[j*4 +: 4] =
                bcd[j*4 +: 4] + 3;
        end

        bcd = {bcd[14:0], binary[i]};
    end
end

endmodule
