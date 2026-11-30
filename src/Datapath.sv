`timescale 1ns / 1ps
module MahmutErenKepez_Datapath(
    input  logic        clk, reset,
    input  logic [1:0]  resultsrc, 
    input  logic        pcsrc,
    input  logic        alusrc,
    input  logic        regwrite,
    input  logic [1:0]  immsrc,
    input  logic [2:0]  alucontrol,
    output logic        zero,
    output logic [31:0] pc,
    input  logic [31:0] instr,
    output logic [31:0] aluout, writedata,
    input  logic [31:0] readdata
);
    logic [31:0] pcnext, pcplus4, pctarget;
    logic [31:0] immext;
    logic [31:0] srca, srcb;
    logic [31:0] result;

    MahmutErenKepez_FlopR #(32) pcreg(.clk(clk), .reset(reset), .d(pcnext), .q(pc));
    MahmutErenKepez_Adder pcadd4(.a(pc), .b(32'd4), .y(pcplus4));
    MahmutErenKepez_Adder pcaddbranch(.a(pc), .b(immext), .y(pctarget));
    MahmutErenKepez_Mux2 #(32) pcmux(.d0(pcplus4), .d1(pctarget), .s(pcsrc), .y(pcnext));

    // Register File
    MahmutErenKepez_RegFile rf(
        .clk(clk), .we3(regwrite), 
        .ra1(instr[19:15]), .ra2(instr[24:20]), .wa3(instr[11:7]),
        .wd3(result), 
        .rd1(srca), 
        .rd2(writedata) // DİKKAT: Burası writedata'ya bağlı!
    );

    MahmutErenKepez_SignExt ext(.instr(instr), .immsrc(immsrc), .immext(immext));
    MahmutErenKepez_Mux2 #(32) srcbmux(.d0(writedata), .d1(immext), .s(alusrc), .y(srcb));
    MahmutErenKepez_ALU alu(.a(srca), .b(srcb), .alucontrol(alucontrol), .result(aluout), .zero(zero));
    MahmutErenKepez_Mux3 #(32) resultmux(.d0(aluout), .d1(readdata), .d2(pcplus4), .s(resultsrc), .y(result));
endmodule