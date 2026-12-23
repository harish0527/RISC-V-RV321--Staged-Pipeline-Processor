`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.11.2026 19:53:18
// Design Name: 
// Module Name: process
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


module process(
input clk,rst,
output wire debug_regwrite,
output wire [4:0] debug_rd,
output wire [31:0] debug_wb_data,
output wire debug_mem_write,
output wire [31:0] debug_mem_addr,
output wire [31:0] debug_mem_data
);
//fetch//
wire [31:0]intrw1,nextw2;// wire for instruction and next instruction address
//////////////////////////////////////
//fetch pipeline//
wire [31:0]pintrw1,pnextw2;//wire for fetch pipeline register
//////////////////////////////////////
//decode slice//
wire [6:0]dopw1;//wire for opcode
wire [31:0]immew2;//wire for immediate value
wire [4:0]rs1w3; // wire for register 01
wire [4:0]rs2w4; // wire for register 02
wire [4:0]rdw5; //wire for output register
wire [2:0]funct3w6; //wire for funct3
wire [6:0]funct7w7; //wire for funct7
//////////////////////////////////////
//decode control//
wire regwritew1;
wire rmemw2;
wire wmemw3;
wire branchw4;
wire jumpw5;
wire jalrw6;
wire ALUsrcw7;
wire memtregw8;
wire [3:0] ALUopw9;
wire [1:0] wb_selw10;
wire store_bytew11;
wire store_halfw12;
wire store_wordw13;
wire load_bytew14;
wire load_halfw15;
wire load_wordw16;
wire un_loadw17;
////////////////////////////////////
//decode reg//
wire [31:0]reg_data1w1,reg_data2w2;
////////////////////////////////////
//decode-execution pipeline register//
wire [2:0]Funct_3W11;
wire [4:0]rdW2;
wire [4:0]rs1W3;
wire [4:0]rs2W4;
wire [31:0]immeW5;
wire regwriteW6;
wire rmemW7;
wire wmemW8;
wire branchW9;
wire jumpW10;
wire jalrW11;
wire Alu_srcW12;
wire [3:0]Alu_opW13;
wire [1:0]wb_selW14;
wire [31:0]reg_data1W15,reg_data2W16;
wire [31:0]Next_instW17;
wire store_bytew18;
wire store_halfw19;
wire store_wordw20;
wire load_bytew21;
wire load_halfw22;
wire load_wordw23;
wire un_loadw24;
/////////////////////////////////////
//execution//
wire [31:0]resw1;
wire zero_flagw2;
/////////////////////////////////////
//exe/mem pipeline register
wire reg_writew1;
wire [31:0]Alu_resw2,reg_data2w3;
wire [4:0]rdw4;
wire mem_readw5,mem_writew6;
wire [1:0] wb_selw7;
wire [31:0]next_intrw8;
wire store_bytew9;
wire store_halfw10;
wire store_wordw11;
wire load_bytew12;
wire load_halfw13;
wire load_wordw14;
wire un_loadw15;
/////////////////////////////////////
//MEMORY block//
wire [31:0]mem_data_outputw1;
/////////////////////////////////////
//mem/wb pipeline register

wire [31:0]alu_resw1;
wire [31:0]mem_data_outputw2;
wire [1:0]wb_selw3;
wire [4:0]rdmw4;
wire reg_writew5;
wire [31:0]next_intrw9;

/////////////////////////////////////
//write back//
wire [31:0]wbw1;//wire from write back
wire wb_enw2;//wire from wb
/////////////////////////////////////////////////////////////////////////////////////
//branch instruction//
wire branch_takenw1;
wire [31:0]branch_addw2;
//////////////////////////////////////////////////////////////////////////////////////////////////////////
//Jump instruction///////
wire rew1;
assign rew1 = branch_takenw1 || jumpW10;
wire [31:0] jalr_targetw2;
wire [31:0] pc_targetw3;
assign jalr_targetw2 = {resw1[31:1], 1'b0};
assign pc_targetw3 = jalrW11 ? jalr_targetw2 : branch_addw2;
//flushing//
reg delayed_flushw1;
///////////////////////////////////////////////////////////////////////////////
//forwarding//
wire [1:0]forward_aw1,forward_bw2;
reg [31:0]forward_data1,forward_data2;
///////////////////////////////////////////////////////////////////////
//stalling//
wire stallw1;
always@(posedge clk or negedge rst)begin
if(!rst)delayed_flushw1 <= 0;
else delayed_flushw1 <= rew1;
end

bcontrol b1(.reg_data1(forward_data1),
            .reg_data2(forward_data2),
            .funct3(Funct_3W11),
            .branch(branchW9),
            .branch_taken(branch_takenw1)
);

branch_tar b2(.next_inst(Next_instW17),
              .imme(immeW5),
              .branch_target(branch_addw2)
);

always@(*)begin//forwarding//
case(forward_aw1)
    2'b00:begin
         forward_data1 = reg_data1W15;
         end
    2'b01:begin
         forward_data1 = Alu_resw2;
         end    
    2'b10:begin
         forward_data1 = wbw1;
         end
  default: forward_data1 = reg_data1W15;
endcase
case(forward_bw2)
    2'b00:begin
         forward_data2 = reg_data2W16;
         end
    2'b01:begin
         forward_data2 = Alu_resw2;
         end    
    2'b10:begin
         forward_data2 = wbw1;
         end
  default: forward_data2 = reg_data2W16;
endcase
end
for_unit f3(.rs1(rs1W3),
            .rs2(rs2W4),
            .rd_exmem(rdw4),
            .rd_memwb(rdmw4),
            .regwrite_exmem(reg_writew1),
            .regwrite_memwb(reg_writew5),
            .forward_a(forward_aw1),
            .forward_b(forward_bw2)
);

hazard_unit h1(.rmem(rmemW7),
               .rd(rdW2),
               .rs1(rs1w3),
               .rs2(rs2w4),
               .opcode(dopw1),
               .stall(stallw1) 
);

fetch f1(.clk(clk),
         .rst(rst),
         .b_target(pc_targetw3),
         .b_select(rew1),
         .stall(stallw1), 
         .intr(intrw1),
         .next(nextw2)
);

fetch_pipe1_reg f2(.clk(clk),
                   .rst(rst),
                   .fetched_intr(intrw1),
                   .fetched_next(nextw2),
                   .flush(rew1 || delayed_flushw1),
                   .stall(stallw1),
                   .instruction(pintrw1),
                   .next_ints(pnextw2)
); 


decslice d1(.fetinst(pintrw1),
            .opcode(dopw1),
            .imme(immew2),
            .rs1(rs1w3),
            .rs2(rs2w4),
            .rd(rdw5),
            .funct3(funct3w6),
            .funct7(funct7w7)
);


deccontrol d2(.opcode(dopw1),
              .funct3(funct3w6),
              .funct7(funct7w7),
              .regwrite(regwritew1),
              .rmem(rmemw2),
              .wmem(wmemw3),
              .branch(branchw4),
              .jump(jumpw5),
              .jalr(jalrw6),
              .ALUsrc(ALUsrcw7),
              .memtreg(memtregw8),
              .ALUop(ALUopw9),
              .wb_sel(wb_selw10),
              .store_byte(store_bytew11),
              .store_half(store_halfw12), 
              .store_word(store_wordw13),
              .load_byte(load_bytew14),
              .load_half(load_halfw15),
              .load_word(load_wordw16),
              .un_load(un_loadw17)
 );   
 
 decodereg d3(.clk(clk),
              .rst(rst),
              .rs1(rs1w3),
              .rs2(rs2w4),
              .rd(rdmw4),
              .write_back(wbw1),
              .write_enable(wb_enw2),
              .reg_data1(reg_data1w1),
              .reg_data2(reg_data2w2)
 );


decode_pipe2_reg d4(.clk(clk),
                    .rst(rst),
                    .stall(stallw1),
                    .funct_3(funct3w6),
                    .Rd(rdw5),
                    .Rs1(rs1w3),
                    .Rs2(rs2w4),
                    .Imme(immew2),
                    .Regwrite(regwritew1),
                    .Store_byte(store_bytew11),
                    .Store_half(store_halfw12), 
                    .Store_word(store_wordw13),
                    .Load_byte(load_bytew14),
                    .Load_half(load_halfw15),
                    .Load_word(load_wordw16),
                    .Un_load(un_loadw17),
                    .Rmem(rmemw2),
                    .Wmem(wmemw3),
                    .Branch(branchw4),
                    .Jump(jumpw5),
                    .Jalr(jalrw6),
                    .alu_src(ALUsrcw7),
                    .alu_op(ALUopw9),
                    .Wb_sel(wb_selw10),
                    .Reg_data1(reg_data1w1),
                    .Reg_data2(reg_data2w2),
                    .flush(rew1),
                    .next_inst(pnextw2),
                    .Funct_3(Funct_3W11),
                    .rd(rdW2),
                    .rs1(rs1W3),
                    .rs2(rs2W4),
                    .imme(immeW5),
                    .regwrite(regwriteW6),
                    .rmem(rmemW7),
                    .wmem(wmemW8),
                    .store_byte(store_bytew18),
                    .store_half(store_halfw19),
                    .store_word(store_wordw20),
                    .load_byte(load_bytew21),
                    .load_half(load_halfw22),
                    .load_word(load_wordw23),
                    .un_load(un_loadw24),
                    .branch(branchW9),
                    .jump(jumpW10),
                    .jalr(jalrW11),
                    .Alu_src(Alu_srcW12),
                    .Alu_op(Alu_opW13),
                    .wb_sel(wb_selW14),
                    .reg_data1(reg_data1W15),
                    .reg_data2(reg_data2W16),
                    .Next_inst(Next_instW17)
);

execution e1(.reg_data1(forward_data1),
             .reg_data2(forward_data2),
             .imme(immeW5),
             .next(Next_instW17),
             .ALUop(Alu_opW13),
             .ALUsrc(Alu_srcW12),
             .res(resw1),
             .zero_flag(zero_flagw2)
);

ex_pipe3_reg e2(.clk(clk),
                .rst(rst),
                .Reg_write(regwriteW6),
                .alu_res(resw1),
                .Reg_data2(forward_data2),
                .Rd(rdW2),
                .rmem(rmemW7),
                .wmem(wmemW8),
                .store_byte(store_bytew18),
                .store_half(store_halfw19),
                .store_word(store_wordw20),
                .load_byte(load_bytew21),
                .load_half(load_halfw22),
                .load_word(load_wordw23),
                .un_load(un_loadw24),
                .Next_intr(Next_instW17),
                .Wb_sel(wb_selW14),
                .reg_write(reg_writew1),
                .Alu_res(Alu_resw2),
                .reg_data2(reg_data2w3),
                .rd(rdw4),
                .mem_read(mem_readw5),
                .mem_write(mem_writew6),
                .Store_byte(store_bytew9),
                .Store_half(store_halfw10),
                .Store_word(store_wordw11),
                .Load_byte(load_bytew12),
                .Load_half(load_halfw13),
                .Load_word(load_wordw14),
                .Un_load(un_loadw15),
                .next_intr(next_intrw8),
                .wb_sel(wb_selw7)
);  
              
mem m1(.alu_res(Alu_resw2),
       .write_data(reg_data2w3),
       .mem_read(mem_readw5),
       .store_byte(store_bytew9),
       .store_half(store_halfw10),
       .store_word(store_wordw11),
       .load_byte(load_bytew12),
       .load_half(load_halfw13),
       .load_word(load_wordw14),
       .un_load(un_loadw15),
       .mem_write(mem_writew6),
       .clk(clk),
       .mem_data_output(mem_data_outputw1)
);

mem_pipe4_reg m2(.clk(clk),
                 .rst(rst),
                 .Alu_res(Alu_resw2),
                 .Mem_data_output(mem_data_outputw1),
                 .Wb_sel(wb_selw7),
                 .Rd(rdw4),
                 .Reg_write(reg_writew1),
                 .Next_intr(next_intrw8),
                 .alu_res(alu_resw1),
                 .mem_data_output(mem_data_outputw2),
                 .wb_sel(wb_selw3),
                 .rd(rdmw4),
                 .reg_write(reg_writew5),
                 .next_intr(next_intrw9)
);

writeback z1(.mem_data_output(mem_data_outputw2),
             .alu_res(alu_resw1),
             .wb_sel(wb_selw3),
             .Next_intr(next_intrw9),
             .writeback(wbw1)
);

assign wb_enw2 = reg_writew5;
assign debug_regwrite = wb_enw2;
assign debug_rd = rdmw4;
assign debug_wb_data = wbw1;
assign debug_mem_write = mem_writew6;
assign debug_mem_addr = Alu_resw2;
assign debug_mem_data = reg_data2w3;

endmodule
