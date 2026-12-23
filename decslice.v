`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2026 18:39:00
// Design Name: 
// Module Name: decslice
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


module decslice(
input [31:0]fetinst,
output reg[6:0]opcode,
output reg[31:0]imme,
output reg[4:0]rs1,//Register Source 1. It's a 5-bit index that points to one of the 32 registers.In the decode stage, this tells the register file which register to read as the first operand.
output reg[4:0]rs2,//Register Source 2. It's a 5-bit index that points to one of the 32 registers.In the decode stage, this tells the register file which register to read as the second operand.
output reg[4:0]rd,//destination register where the result will be stored. ex: add x1,x2,x3::: x1=rd, x2 = rs1, x3 = rs2
output reg[2:0]funct3,
output reg[6:0]funct7);


always@(*)begin
 
opcode  = fetinst[6:0];  // common slicing 
rd      = fetinst[11:7];
funct3  = fetinst[14:12];
rs1     = fetinst[19:15];
rs2     = fetinst[24:20];
funct7  = fetinst[31:25];


case(opcode)
    // I-TYPE
    7'b0010011, //I-Type (Arithmetic)
    7'b0000011, // I-Type loads,I-Type JALR
    7'b1100111 : imme = {{20{fetinst[31]}}, fetinst[31:20]};// the 32nd bit is extended as sign bit and the remaining bits are filled with the 12 bits of the immediate data 
    //***************************************************//
    // S-TYPE
    7'b0100011 : imme = {{20{fetinst[31]}},fetinst[31:25],fetinst[11:7]};//the 32nd bit is extended as sign bit and the remaining bits are filled with a 12 bits seperated by 7 bit and 5 bit
    //***************************************************//
    // B-TYPE
    7'b1100011 : imme = {{19{fetinst[31]}},fetinst[31],fetinst[7],fetinst[30:25],fetinst[11:8],1'b0};//the 32nd bit is extended as sign bit and the remaining bits are filled with a 12 bits seperated by 1 bit, 4 bit, 6 bit and 1 bit and the last is made to 0
    //**************************************************//
    //J-TYPE
    7'b1101111 : imme = {{11{fetinst[31]}}, fetinst[31], fetinst[19:12], fetinst[20], fetinst[30:21], 1'b0};// the 32 bit immediate is scattered across the 32-bit fetched instruction
    //**************************************************//
    //U-TYPE
    7'b0110111, 
    7'b0010111 : imme = {fetinst[31:12], 12'b0};//the 32 bit are from the first 20 bit is from the fetched instruction and the remaining bits are made to 0
    //**************************************************//
    //R-TYPE
    7'b0110011 : imme = 32'b0;// As there is no immediate in the R-type 
    default    : imme = 32'b0;
    endcase
end
endmodule
