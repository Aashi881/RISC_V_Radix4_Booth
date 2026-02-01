`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2026 12:52:55
// Design Name: 
// Module Name: booth_encoder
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


module booth_encoder(
    input [2:0] y,
    output reg signed [2:0] booth
);
always @(*) begin
    case (y)
        3'b000, 3'b111: booth = 0;
        3'b001, 3'b010: booth = 1;
        3'b011:         booth = 2;
        3'b100:         booth = -2;
        3'b101, 3'b110: booth = -1;
        default:        booth = 0;
    endcase
end
endmodule

