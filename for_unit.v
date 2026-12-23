`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 20:10:30
// Design Name: 
// Module Name: for_unit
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


module for_unit(
input [4:0]rs1, rs2,
input [4:0]rd_exmem, rd_memwb,
input regwrite_exmem, regwrite_memwb,
output reg [1:0]forward_a,forward_b
);

always@(*)begin
forward_a=0;
forward_b=0;
if(regwrite_exmem == 1 && rd_exmem != 5'b00000 && rd_exmem == rs1)forward_a = 2'b01;
else if(regwrite_memwb == 1 && rd_memwb != 5'b00000 && rd_memwb == rs1)forward_a = 2'b10;
if(regwrite_exmem == 1 && rd_exmem != 5'b00000 && rd_exmem == rs2)forward_b = 2'b01;
else if(regwrite_memwb == 1 && rd_memwb != 5'b00000 && rd_memwb == rs2)forward_b = 2'b10;
end
endmodule
