`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2026 18:39:44
// Design Name: 
// Module Name: deccontrol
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


module deccontrol(
    input [6:0] opcode,
    input [2:0] funct3,
    input [6:0] funct7,

    output reg regwrite,
    output reg store_byte,
    output reg store_half, 
    output reg store_word,
    output reg load_byte, 
    output reg load_half,
    output reg load_word,
    output reg un_load,
    output reg rmem,
    output reg wmem,
    output reg branch,
    output reg jump,
    output reg jalr,
    output reg ALUsrc,
    output reg memtreg,
    output reg [3:0] ALUop,
    output reg [1:0] wb_sel,
    output reg illegal
);
//==================== DECODE CONTROL UNIT ====================
// Purpose: Generate control signals based on instruction type
// Inputs : opcode (7 bits), funct3 (3 bits), funct7 (7 bits)
// Outputs: Control signals for pipeline stages
//          - regwrite : enable register write-back
//          - rmem     : enable memory read
//          - wmem     : enable memory write
//          - branch   : branch instruction flag
//          - jump     : jump instruction flag
//          - ALUsrc   : select immediate vs register operand
//          - memtreg  : select memory output for register write
//          - ALUop    : 4-bit code for ALU operation
//==============================================================

always @(*) begin

    // Default control signals
    regwrite = 0;
    rmem     = 0;
    wmem     = 0;
    store_byte = 0;
    store_half = 0; 
    store_word = 0;
    load_byte = 0;
    load_half = 0;
    load_word = 0;
    un_load = 0;
    branch   = 0;
    jump     = 0;
    jalr     = 0;
    ALUsrc   = 0;
    memtreg  = 0;
    ALUop    = 4'b0000;
    wb_sel   = 2'b00;
    illegal  = 1;

    case (opcode)

        // R-TYPE INSTRUCTIONS
        7'b0110011: begin
            case ({funct7, funct3})

                {7'b0000000, 3'b000}: begin
                    ALUop = 4'b0000; // ADD
                    illegal = 0;
                end

                {7'b0100000, 3'b000}: begin
                    ALUop = 4'b0001; // SUB
                    illegal = 0;
                end

                {7'b0000000, 3'b111}: begin
                    ALUop = 4'b0010; // AND
                    illegal = 0;
                end

                {7'b0000000, 3'b110}: begin
                    ALUop = 4'b0011; // OR
                    illegal = 0;
                end

                {7'b0000000, 3'b100}: begin
                    ALUop = 4'b0100; // XOR
                    illegal = 0;
                end

                {7'b0000000, 3'b001}: begin
                    ALUop = 4'b0101; // SLL
                    illegal = 0;
                end

                {7'b0000000, 3'b101}: begin
                    ALUop = 4'b0110; // SRL
                    illegal = 0;
                end

                {7'b0100000, 3'b101}: begin
                    ALUop = 4'b0111; // SRA
                    illegal = 0;
                end

                {7'b0000000, 3'b010}: begin
                    ALUop = 4'b1000; // SLT
                    illegal = 0;
                end

                {7'b0000000, 3'b011}: begin
                    ALUop = 4'b1001; // SLTU
                    illegal = 0;
                end

            endcase

            if (!illegal)
                regwrite = 1;
        end


        // I-TYPE ARITHMETIC INSTRUCTIONS
        7'b0010011: begin
            ALUsrc = 1;

            case (funct3)

                3'b000: begin
                    ALUop = 4'b0000; // ADDI
                    illegal = 0;
                end

                3'b111: begin
                    ALUop = 4'b0010; // ANDI
                    illegal = 0;
                end

                3'b110: begin
                    ALUop = 4'b0011; // ORI
                    illegal = 0;
                end

                3'b100: begin
                    ALUop = 4'b0100; // XORI
                    illegal = 0;
                end

                3'b010: begin
                    ALUop = 4'b1000; // SLTI
                    illegal = 0;
                end

                3'b011: begin
                    ALUop = 4'b1001; // SLTIU
                    illegal = 0;
                end

                3'b001: begin
                    if (funct7 == 7'b0000000) begin
                        ALUop = 4'b0101; // SLLI
                        illegal = 0;
                    end
                end

                3'b101: begin
                    if (funct7 == 7'b0000000) begin
                        ALUop = 4'b0110; // SRLI
                        illegal = 0;
                    end
                    else if (funct7 == 7'b0100000) begin
                        ALUop = 4'b0111; // SRAI
                        illegal = 0;
                    end
                end

            endcase

            if (!illegal)
                regwrite = 1;
        end


        // LOAD INSTRUCTIONS
        7'b0000011: begin
            case (funct3)
                3'b000:begin    
                       regwrite = 1;
                       rmem     = 1;
                       load_byte=1; 
                       un_load=0;
                       ALUsrc   = 1;
                       memtreg  = 1;
                       wb_sel   = 2'b01;
                       ALUop    = 4'b0000; // Address = rs1 + imm
                       illegal  = 0; // LB
                       end         
                3'b001:begin // LH
                       regwrite = 1;
                       rmem     = 1;
                       load_half=1; 
                       un_load=0;
                       ALUsrc   = 1;
                       memtreg  = 1;
                       wb_sel   = 2'b01;
                       ALUop    = 4'b0000; // Address = rs1 + imm
                       illegal  = 0; // LH
                       end
                3'b010:begin // LW
                       regwrite = 1;
                       rmem     = 1;
                       load_word =1; 
                       un_load = 0;
                       ALUsrc   = 1;
                       memtreg  = 1;
                       wb_sel   = 2'b01;
                       ALUop    = 4'b0000; // Address = rs1 + imm
                       illegal  = 0; // Lw
                       end
                3'b100:begin // LBU
                       regwrite = 1;
                       rmem     = 1;
                       load_byte=1; 
                       un_load=1;
                       ALUsrc   = 1;
                       memtreg  = 1;
                       wb_sel   = 2'b01;
                       ALUop    = 4'b0000; // Address = rs1 + imm
                       illegal  = 0; 
                       end 
                3'b101: begin // LHU
                    regwrite = 1;
                    rmem     = 1;
                    load_half= 1; 
                    un_load  = 1;
                    ALUsrc   = 1;
                    memtreg  = 1;
                    wb_sel   = 2'b01;
                    ALUop    = 4'b0000; // Address = rs1 + imm
                    illegal  = 0; 
                    end
            endcase
        end


        // STORE INSTRUCTIONS
        7'b0100011: begin
            case (funct3)
                3'b000:begin // SB
                       wmem       = 1;
                       store_byte = 1;
                       ALUsrc     = 1;
                       ALUop      = 4'b0000; // Address = rs1 + imm
                       illegal    = 0;
                       end
                3'b001:begin // SH
                       wmem       = 1;
                       store_half = 1;
                       ALUsrc     = 1;
                       ALUop      = 4'b0000; // Address = rs1 + imm
                       illegal    = 0;                       
                       end
                3'b010:begin // SW
                       wmem       = 1;
                       store_word = 1;
                       ALUsrc     = 1;
                       ALUop      = 4'b0000; // Address = rs1 + imm
                       illegal    = 0;
                end
            endcase
        end


        // BRANCH INSTRUCTIONS
        7'b1100011: begin
            case (funct3)
                3'b000, // BEQ
                3'b001, // BNE
                3'b100, // BLT
                3'b101, // BGE
                3'b110, // BLTU
                3'b111: begin // BGEU
                    branch = 1;
                    ALUop  = 4'b0001; // SUB
                    illegal = 0;
                end
            endcase
        end


        // JAL
        7'b1101111: begin
            regwrite = 1;
            jump     = 1;
            wb_sel   = 2'b10; // PC + 4
            illegal  = 0;
        end


        // JALR
        7'b1100111: begin
            if (funct3 == 3'b000) begin
                regwrite = 1;
                jump     = 1;
                jalr     = 1;
                ALUsrc   = 1;
                ALUop    = 4'b0000; // rs1 + immediate
                wb_sel   = 2'b10; // PC + 4
                illegal  = 0;
            end
        end


        // LUI
        7'b0110111: begin
            regwrite = 1;
            ALUsrc   = 1;
            ALUop    = 4'b1010;
            wb_sel   = 2'b00; // ALU result
            illegal  = 0;
        end


        // AUIPC
        7'b0010111: begin
            regwrite = 1;
            ALUsrc   = 1;
            ALUop    = 4'b1011;
            wb_sel   = 2'b00; // ALU result
            illegal  = 0;
        end

    endcase
end

endmodule
