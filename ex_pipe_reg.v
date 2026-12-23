`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.11.2026 12:39:59
// Design Name: 
// Module Name: ex_pipe3_reg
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


module ex_pipe3_reg(
input clk,rst,
input Reg_write,
input [31:0]alu_res,Reg_data2,
input [4:0]Rd,
input rmem,wmem,
input store_byte,
input store_half,
input store_word,
input load_byte,
input load_half,
input load_word,
input un_load,
input [31:0]Next_intr,
input [1:0] Wb_sel,
output reg reg_write,
output reg [31:0]Alu_res,reg_data2,
output reg [4:0]rd,
output reg Store_byte,
output reg Store_half,
output reg Store_word,
output reg Load_byte,
output reg Load_half,
output reg Load_word,
output reg Un_load,
output reg mem_read,mem_write,
output reg [31:0]next_intr,
output reg [1:0] wb_sel
);

always@(posedge clk or negedge rst)begin
if(!rst)begin
reg_write <= 0;
Alu_res  <= 0;
reg_data2  <= 0;
rd  <= 0;
mem_read  <= 0;
mem_write  <= 0;
Store_byte<=0;
Store_half<=0;
Store_word<=0;
Load_byte<=0;
Load_half<=0;
Load_word<=0;
Un_load<=0;
next_intr <= 0;
wb_sel  <= 0;
end
else begin
reg_write <= Reg_write;
Alu_res  <= alu_res;
reg_data2  <= Reg_data2;
rd  <= Rd;
mem_read  <= rmem;
mem_write  <= wmem;
Store_byte<=store_byte;
Store_half<=store_half;
Store_word<=store_word;
Load_byte<=load_byte;
Load_half<=load_half;
Load_word<=load_word;
Un_load<=un_load;
wb_sel  <= Wb_sel;
next_intr <= Next_intr;
end
end
endmodule
