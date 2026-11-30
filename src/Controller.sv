`timescale 1ns / 1ps
module MahmutErenKepez_Controller(
    input  logic [6:0] op,
    input  logic [2:0] funct3,
    input  logic       funct7b5,
    input  logic       zero,
    output logic [1:0] resultsrc, // Eski adi memtoreg, simdi 2 bit (JAL icin)
    output logic       memwrite,
    output logic       pcsrc,
    output logic       alusrc,
    output logic       regwrite,
    output logic [1:0] immsrc,
    output logic [2:0] alucontrol
);
    logic [1:0] aluop;
    logic       branch, jump;

    // --- Main Decoder ---
    always_comb begin
        // Varsayilanlar
        regwrite=0; resultsrc=2'b00; memwrite=0; alusrc=0; 
        immsrc=2'b00; branch=0; aluop=2'b00; jump=0;

        case(op)
            7'b0000011: begin // lw
                regwrite=1; resultsrc=2'b01; alusrc=1; immsrc=2'b00; aluop=2'b00;
            end
            7'b0100011: begin // sw
                memwrite=1; alusrc=1; immsrc=2'b01; aluop=2'b00;
            end
            7'b0110011: begin // R-type
                regwrite=1; resultsrc=2'b00; aluop=2'b10;
            end
            7'b1100011: begin // beq
                branch=1; aluop=2'b01; immsrc=2'b10;
            end
            7'b0010011: begin // I-type ALU (addi)
                regwrite=1; resultsrc=2'b00; alusrc=1; immsrc=2'b00; aluop=2'b10;
            end
            7'b1101111: begin // jal
                regwrite=1; resultsrc=2'b10; jump=1; immsrc=2'b11; aluop=2'bxx;
            end
            default: ;
        endcase
    end

    // Branch Logic
    assign pcsrc = (branch & zero) | jump;

    // --- ALU Decoder ---
    always_comb begin
        case(aluop)
            2'b00: alucontrol = 3'b010; // ADD (lw/sw)
            2'b01: alucontrol = 3'b110; // SUB (beq)
            2'b10: case(funct3)         // R-type / I-type
                     3'b000: if (op==7'b0110011 && funct7b5) alucontrol = 3'b110; // sub
                             else alucontrol = 3'b010; // add
                     3'b010: alucontrol = 3'b111; // slt
                     3'b110: alucontrol = 3'b001; // or
                     3'b111: alucontrol = 3'b000; // and
                     default: alucontrol = 3'bxxx;
                   endcase
            default: alucontrol = 3'bxxx;
        endcase
    end
endmodule