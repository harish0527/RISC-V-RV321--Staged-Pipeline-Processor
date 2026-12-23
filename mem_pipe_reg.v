`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.11.2026 13:49:00
// Design Name: 
// Module Name: mem_pipe4_reg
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


module mem_pipe4_reg(
input clk,rst,
input [31:0]Alu_res,
input [31:0]Mem_data_output,
input [1:0]Wb_sel,
input [4:0]Rd,
input Reg_write,
input [31:0]Next_intr,
output reg[31:0]alu_res,
output reg[31:0]mem_data_output,
output reg[1:0]wb_sel,
output reg [4:0]rd,
output reg reg_write,
output reg [31:0]next_intr

);

always@(posedge clk or negedge rst)begin
if(!rst)begin
alu_res<=0;
mem_data_output<=0;
wb_sel<=0;
rd<=0;
reg_write<=0;
next_intr <= 0;
end
else begin
alu_res<=Alu_res;
mem_data_output<=Mem_data_output;
wb_sel<=Wb_sel;
rd<=Rd;
reg_write<=Reg_write;
next_intr<=Next_intr;
end
end
endmodule
