`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 18:28:47
// Design Name: 
// Module Name: writeback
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


module writeback(
input [31:0]mem_data_output,
input [31:0]alu_res,
input [1:0] wb_sel,
input [31:0]Next_intr,
output reg[31:0]writeback
);

always @(*) begin
    case (wb_sel)
        2'b00: writeback = alu_res;
        2'b01: writeback = mem_data_output;
        2'b10: writeback = Next_intr;
        default: writeback = 32'b0;
    endcase
end
endmodule
