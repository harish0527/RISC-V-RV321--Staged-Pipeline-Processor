`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.09.2026 19:01:41
// Design Name: 
// Module Name: fetch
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


module fetch #(parameter width = 32)(  // 32-bit wide  
input clk,
input rst,
input stall,
input [width-1:0]b_target,//address of the instruction stored in the .mem file
input b_select,// a selecting flag where if we need to jump into a particular address this is used (while using jmp and branch instruction)
output reg [width-1:0]intr,//it is the instruction that is in the selected address
output reg [width-1:0]next// it shows where the next instruction is stored 
);

reg [width-1:0]pc;//progrm counter 

reg [width-1:0] ins [0:1023];//a memory unit of 4kb each with 32-bit wide

initial begin
    $readmemh("D:/projects/shib11/shib11.srcs/sources_1/new/pro.mem", ins);//instantiation of memory block 
end

always @(posedge clk or negedge rst)begin
if(!rst)begin
 pc <= 0;
 intr <= 0;
 next <= 0;//reseting to get a fresh start
end
else if(b_select) begin
pc <= b_target;
intr <= ins[pc[11:2]];// Fetch instruction from the current PC   
next <= pc + 4; // Store PC + 4 for the current instruction
end
else if(stall) begin
pc <= pc;//giving the same address for stalling purpose//
intr <= intr;
next <= next;
end
else begin
pc <= pc + 4;
intr <= ins[pc[11:2]];// Fetch instruction from the current PC   
next <= pc + 4; // Store PC + 4 for the current instruction
end
end
endmodule
