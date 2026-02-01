`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2026 12:56:39
// Design Name: 
// Module Name: radix4_booth_multiplier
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


module radix4_booth_multiplier(
    input signed [7:0] A,
    input signed [7:0] B,
    output reg signed [15:0] P
);
integer i;
reg signed [15:0] temp;

always @(*) begin
    temp = 0;
    for (i = 0; i < 8; i = i + 2) begin
        case ({B[i+1], B[i], (i==0 ? 1'b0 : B[i-1])})
            3'b001, 3'b010: temp = temp + (A <<< i);
            3'b011:         temp = temp + (A <<< (i+1));
            3'b100:         temp = temp - (A <<< (i+1));
            3'b101, 3'b110: temp = temp - (A <<< i);
            default:        temp = temp;
        endcase
    end
    P = temp;
end
endmodule
