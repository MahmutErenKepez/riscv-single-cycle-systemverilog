`timescale 1ns / 1ps
module MahmutErenKepez_Top(
    input  logic        clk, reset,
    output logic [31:0] writedata, dataadr,
    output logic        memwrite
);
    logic [31:0] pc, instr, readdata;
    logic [31:0] pc_cpu;

    MahmutErenKepez_RISCV riscv(
        .clk(clk), .reset(reset), 
        .aluout(dataadr), 
        .writedata(writedata), // En dış kablo
        .memwrite(memwrite), 
        .pc_out(pc_cpu),
        .instr(instr), 
        .readdata(readdata)
    );

    MahmutErenKepez_InstMem imem(.a(pc_cpu[7:2]), .rd(instr));
    MahmutErenKepez_DataMem dmem(.clk(clk), .we(memwrite), .a(dataadr), .wd(writedata), .rd(readdata));
endmodule