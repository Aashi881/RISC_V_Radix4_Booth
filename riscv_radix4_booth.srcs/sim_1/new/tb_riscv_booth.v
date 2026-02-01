`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2026 13:00:25
// Design Name: 
// Module Name: tb_riscv_booth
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


module tb_riscv_booth;
reg signed [7:0] A, B;
wire signed [15:0] RESULT;

top_riscv DUT (
    .A(A),
    .B(B),
    .RESULT(RESULT)
);

initial begin
    A = 8'sd7;
    B = -8'sd3;
    #10;

    A = -8'sd4;
    B = 8'sd5;
    #10;

    $stop;
end
endmodule
