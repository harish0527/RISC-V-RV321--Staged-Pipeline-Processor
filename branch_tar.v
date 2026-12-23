`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 18:22:55
// Design Name: 
// Module Name: branch_tar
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


module branch_tar(
input [31:0]next_inst,imme,
output reg [31:0]branch_target
);

always@(*)begin
branch_target = next_inst - 4 + imme;
end
endmodule
