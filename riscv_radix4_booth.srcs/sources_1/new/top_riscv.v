`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2026 12:59:18
// Design Name: 
// Module Name: top_riscv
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


module top_riscv(
    input signed [7:0] A,
    input signed [7:0] B,
    output signed [15:0] RESULT
);

wire mul_en;
wire signed [15:0] mul_out;

control_unit CU (
    .opcode(7'b0110011),
    .mul_en(mul_en)
);

radix4_booth_multiplier MUL (
    .A(A),
    .B(B),
    .P(mul_out)
);

assign RESULT = (mul_en) ? mul_out : 16'd0;

endmodule
