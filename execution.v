`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.10.2026 13:19:15
// Design Name: 
// Module Name: execution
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


module execution(
input [31:0]reg_data1,reg_data2,
input [31:0] imme,
input [31:0]next,
input [3:0]ALUop,
input ALUsrc,
output reg[31:0]res,
output zero_flag
);

wire [31:0] alu_in2;//taken as wire bcz it is used as for the input for the combinational logic unless it is an sequential we need to use wire 
assign alu_in2 = (ALUsrc) ? imme : reg_data2;
always @(*)begin
    case(ALUop)
     4'b0000 : res = reg_data1 + alu_in2;//ADD or ADDI
     4'b0001 : res = reg_data1 - alu_in2;//SUB or SUBI
     4'b0010 : res = reg_data1 & alu_in2;//AND
     4'b0011 : res = reg_data1 | alu_in2;//OR
     4'b0100 : res = reg_data1 ^ alu_in2;//XOR
     4'b0101 : res = reg_data1 << alu_in2[4:0];//SLL
     4'b0110 : res = reg_data1 >> alu_in2[4:0];//SRL
     4'b0111 : res = $signed(reg_data1) >>> alu_in2[4:0];//for SRA we need to copy the MSB bit so we need to consider the last bit  
     4'b1000 : res = ($signed(reg_data1) < $signed(alu_in2))?32'b1:32'b0;//SLT
     4'b1001 : res = (reg_data1 < alu_in2)?32'b1:32'b0;//SLTU(Set less than unsigned)
     4'b1010 : res = imme;//LUI ==  the output will be the 20 bit of immediate data and the remaining will be of 0 
     4'b1011 : res = next + imme - 4;//AUIPC == the output will be the addition of present program counter with the shifted 12 bits of immediate
     default : res = 32'b0;
    endcase
end
assign zero_flag = (res == 0);
endmodule
