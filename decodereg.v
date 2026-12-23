`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.10.2026 19:09:19
// Design Name: 
// Module Name: decodereg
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


module decodereg(
input clk,rst,
input [4:0]rs1,rs2,
input [4:0]rd,
input [31:0]write_back,
input write_enable,
output reg[31:0]reg_data1,reg_data2
);

reg [31:0] regfile [0:31]; // 32 registers, each 32-bit wide

integer i;

always @(*)begin
 if (rs1 == 5'd0)
        reg_data1 = 32'b0;
    else if (write_enable && rd != 5'd0 && rd == rs1)
        reg_data1 = write_back;
    else
        reg_data1 = regfile[rs1];

    if (rs2 == 5'd0)
        reg_data2 = 32'b0;
    else if (write_enable && rd != 5'd0 && rd == rs2)
        reg_data2 = write_back;
    else
        reg_data2 = regfile[rs2];
end
always @(posedge clk or negedge rst)begin
if (!rst) begin
   for (i = 0; i < 32; i = i + 1)
     regfile[i] <= 0;
     end
else if(write_enable == 1 && rd != 0)begin//rd is mentioned bcz in RISC-V the x0 or the first register is always hard wired to 0
   regfile[rd] <= write_back;//we will be storing the computed value that comes outof the write back unit into the register where it needs to be stored 

end
end

endmodule
