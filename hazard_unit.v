`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 13:36:47
// Design Name: 
// Module Name: hazard_unit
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


module hazard_unit(
input rmem,
input [4:0]rd,
input [4:0]rs1,rs2,
input [6:0]opcode,
output reg stall 
);

reg use_rs1;
reg use_rs2;
always@(*)begin
stall = 0;
use_rs1 = 0;
use_rs2 = 0;
if(opcode == 7'b0110011 || opcode == 7'b0100011 || opcode == 7'b1100011)begin
use_rs1 = 1;
use_rs2 = 1;
end 
else if(opcode == 7'b0010011 || opcode == 7'b0000011 || opcode == 7'b1100111)begin
use_rs1 = 1;
use_rs2 = 0;
end
if(rmem && use_rs1 && rd != 0 && rs1 == rd)stall = 1;
if(rmem && use_rs2 && rd != 0 && rs2 == rd)stall = 1;
end
endmodule
