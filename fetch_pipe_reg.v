`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 18:47:11
// Design Name: 
// Module Name: fetch_pipe1_reg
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


module fetch_pipe1_reg(
input clk,rst,
input [31:0]fetched_intr,
input [31:0]fetched_next,
input flush,
input stall,
output reg[31:0]instruction,
output reg[31:0]next_ints
);

always@(posedge clk or negedge rst)begin
if(!rst)begin
instruction <= 0;
next_ints <= 0;
end
else begin 
if(flush)begin
instruction <= 0;
next_ints <= 0;
end
else if(stall) begin
instruction <= instruction;
next_ints <= next_ints;
end
else begin
instruction <= fetched_intr;
next_ints <= fetched_next;
end
end
end
endmodule
