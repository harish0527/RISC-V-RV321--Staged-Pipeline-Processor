`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 17:25:36
// Design Name: 
// Module Name: bcontrol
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


module bcontrol(
input [31:0] reg_data1,
input [31:0] reg_data2,
input [2:0] funct3,
input branch,
output reg branch_taken
);
always@(*)begin
branch_taken = 0;
if(funct3 == 3'b000 && branch == 1 && reg_data1 == reg_data2) branch_taken = 1;//BEQ//
if(funct3 == 3'b001 && branch == 1 && reg_data1 != reg_data2) branch_taken = 1;//BNE//
if(funct3 == 3'b100 && branch == 1 && $signed(reg_data1) < $signed(reg_data2)) branch_taken = 1;//BLT//
if(funct3 == 3'b101 && branch == 1 && $signed(reg_data1) >= $signed(reg_data2)) branch_taken = 1;//BGE//
if(funct3 == 3'b110 && branch == 1 && reg_data1 < reg_data2) branch_taken = 1;//BLTU//
if(funct3 == 3'b111 && branch == 1 && reg_data1 >= reg_data2) branch_taken = 1;//BGEU//
end
endmodule
