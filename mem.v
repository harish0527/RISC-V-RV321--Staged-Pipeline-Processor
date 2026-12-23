`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.11.2026 08:39:59
// Design Name: 
// Module Name: mem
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


module mem(
input [31:0]alu_res,
input [31:0]write_data,
input store_byte,
input store_half,
input store_word,
input load_byte,
input load_half,
input load_word,
input un_load,
input mem_read,
input mem_write,
input clk,
output reg[31:0]mem_data_output
);


reg [31:0]data_mem[0:1023];
reg [7:0]sel_byte;
reg [15:0] sel_half;
integer i;
initial begin
for(i=0;i<1024;i=i+1)begin
   data_mem[i] = 0;
end
end
always@(posedge clk)begin
if( mem_write == 1 && store_byte == 1 )begin//for store-bit instruction
case(alu_res[1:0])
        2'b00:data_mem[alu_res[11:2]][7:0] <= write_data[7:0];
        2'b01:data_mem[alu_res[11:2]][15:8] <= write_data[7:0];
        2'b10:data_mem[alu_res[11:2]][23:16] <= write_data[7:0];
        2'b11:data_mem[alu_res[11:2]][31:24] <= write_data[7:0];
endcase
end
if( mem_write == 1 && store_half == 1 )begin//for store-byte instruction
    case (alu_res[1:0])
        2'b00: data_mem[alu_res[11:2]][15:0] <= write_data[15:0];
        2'b10: data_mem[alu_res[11:2]][31:16] <= write_data[15:0];
        default: ; 
    endcase
end
if( mem_write == 1 && store_word == 1 )begin//for store-bit instruction
    data_mem[alu_res[11:2]] <= write_data;
end
end
always@(*)begin
sel_byte = 8'b0;
sel_half = 16'b0;
mem_data_output = 32'b0;
if(mem_read == 1 && load_byte == 1)begin//lb
    case(alu_res[1:0])
        2'd0: sel_byte = data_mem[alu_res[11:2]][7:0];
        2'd1: sel_byte = data_mem[alu_res[11:2]][15:8];
        2'd2: sel_byte = data_mem[alu_res[11:2]][23:16];
        2'd3: sel_byte = data_mem[alu_res[11:2]][31:24];
    endcase
    if(un_load == 0) mem_data_output = {{24{sel_byte[7]}}, sel_byte};
    else mem_data_output = {24'b0,sel_byte};
end
else if(mem_read == 1 && load_half == 1)begin//lh
   if(alu_res[1] == 0)sel_half = data_mem[alu_res[11:2]][15:0];
   else sel_half = data_mem[alu_res[11:2]][31:16];
   if(un_load == 0) mem_data_output = {{16{sel_half[15]}}, sel_half};
   else mem_data_output = {16'b0,sel_half};
end
else if(mem_read == 1 && load_word == 1) mem_data_output = data_mem[alu_res[11:2]];//lw
else mem_data_output = 0;
end 
endmodule
