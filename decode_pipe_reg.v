`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 19:10:13
// Design Name: 
// Module Name: decode_pipe2_reg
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


module decode_pipe2_reg(
input clk,rst,
input [2:0]funct_3,//from slice//
input [4:0]Rd,//from slice//
input [4:0]Rs1,//from slice//
input [4:0]Rs2,//from slice//
input [31:0]Imme,//from slice//
input Regwrite,//from decode control//
input Store_byte,
input Store_half, 
input Store_word,
input Load_byte, 
input Load_half,
input Load_word,
input Un_load,
input Rmem,//from decode control//
input Wmem,//from decode control//
input Branch,//from decode control//
input Jump,//from decode control//
input Jalr,//from decode control//
input alu_src,//from decode control//
input [3:0]alu_op,//from decode control//
input [1:0]Wb_sel,//from decode control//
input [31:0]Reg_data1,Reg_data2,//from decode register//
input [31:0]next_inst,//from fetch//
input flush,
input stall,
output reg[2:0]Funct_3,//from slice//
output reg[4:0]rd,//from slice//
output reg[4:0]rs1,//from slice//
output reg[4:0]rs2,//from slice//
output reg[31:0]imme,//from slice//
output reg regwrite,//from decode control//
output reg store_byte,//from decode control//
output reg store_half, //from decode control//
output reg store_word,//from decode control//
output reg load_byte, //from decode control//
output reg load_half,//from decode control//
output reg load_word,//from decode control//
output reg un_load,//from decode control//
output reg rmem,//from decode control//
output reg wmem,//from decode control//
output reg branch,//from decode control//
output reg jump,//from decode control//
output reg jalr,//from decode control//
output reg Alu_src,//from decode control//
output reg [3:0]Alu_op,//from decode control//
output reg [1:0]wb_sel,//from decode control//
output reg [31:0]reg_data1,reg_data2,//from decode register//
output reg [31:0]Next_inst//from fetch//
);

always@(posedge clk or negedge rst)begin
if(!rst)begin
Funct_3<= 0;
rd<= 0;
rs1<= 0;
rs2<= 0;
imme<= 0;
regwrite<= 0;
rmem<= 0;
wmem<= 0;
branch<= 0;
jump<= 0;
jalr<= 0;
Alu_src<= 0;
Alu_op<= 0;
wb_sel<= 0;
reg_data1<= 0;
reg_data2<= 0;
Next_inst <= 0;
store_byte<=0;
store_half<=0;
store_word<=0;
load_byte<=0;
load_half<=0;
load_word<=0;
un_load<=0;
end
else begin
if(flush)begin
Funct_3<= 0;
rd<= 0;
rs1<= 0;
rs2<= 0;
imme<= 0;
regwrite<= 0;
rmem<= 0;
wmem<= 0;
branch<= 0;
jump<= 0;
jalr<= 0;
Alu_src<= 0;
Alu_op<= 0;
wb_sel<= 0;
reg_data1<= 0;
reg_data2<= 0;
Next_inst <= 0;
store_byte<=0;
store_half<=0;
store_word<=0;
load_byte<=0;
load_half<=0;
load_word<=0;
un_load<=0;
end
else if (stall)begin
Funct_3<= 0;
rd<= 0;
rs1<= 0;
rs2<= 0;
imme<= 0;
regwrite<= 0;
rmem<= 0;
wmem<= 0;
branch<= 0;
jump<= 0;
jalr<= 0;
Alu_src<= 0;
Alu_op<= 0;
wb_sel<= 0;
reg_data1<= 0;
reg_data2<= 0;
Next_inst <= 0;
store_byte<=0;
store_half<=0;
store_word<=0;
load_byte<=0;
load_half<=0;
load_word<=0;
un_load<=0;
end
else begin
Funct_3<= funct_3;
rd<= Rd;
rs1<= Rs1;
rs2<= Rs2;
imme<= Imme;
regwrite<= Regwrite;
rmem<= Rmem;
wmem<= Wmem;
branch<= Branch;
jump<= Jump;
jalr<= Jalr;
Alu_src<= alu_src;
Alu_op<= alu_op;
wb_sel<= Wb_sel;
reg_data1<= Reg_data1;
reg_data2<= Reg_data2;
Next_inst <= next_inst;
store_byte<=Store_byte;
store_half<=Store_half;
store_word<=Store_word;
load_byte<=Load_byte;
load_half<=Load_half;
load_word<=Load_word;
un_load<=Un_load;
end
end
end
endmodule
