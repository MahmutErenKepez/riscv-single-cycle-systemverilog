`timescale 1ns / 1ps
module MahmutErenKepez_RISCV(
    input  logic        clk, reset,
    output logic [31:0] aluout, writedata,
    output logic        memwrite,
    output logic [31:0] pc_out,
    input  logic [31:0] instr, readdata
);
    logic       alusrc, regwrite, pcsrc, zero;
    logic [1:0] resultsrc, immsrc;
    logic [2:0] alucontrol;
    logic [31:0] pc;

    assign pc_out = pc;

    MahmutErenKepez_Controller c(
        .op(instr[6:0]), .funct3(instr[14:12]), .funct7b5(instr[30]), .zero(zero),
        .resultsrc(resultsrc), .memwrite(memwrite), .pcsrc(pcsrc),
        .alusrc(alusrc), .regwrite(regwrite), .immsrc(immsrc),
        .alucontrol(alucontrol)
    );

    MahmutErenKepez_Datapath dp(
        .clk(clk), .reset(reset), .resultsrc(resultsrc), .pcsrc(pcsrc),
        .alusrc(alusrc), .regwrite(regwrite), .immsrc(immsrc),
        .alucontrol(alucontrol), .zero(zero), .pc(pc), .instr(instr),
        .aluout(aluout), 
        .writedata(writedata), // Buranın bağlı olması şart!
        .readdata(readdata)
    );
endmodule