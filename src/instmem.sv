`timescale 1ns / 1ps
module MahmutErenKepez_InstMem(input logic [5:0] a, output logic [31:0] rd);
    logic [31:0] RAM[63:0];

    initial begin
        // --- TEST PROGRAMI ---
        RAM[0] = 32'h00000013; // NOP
        RAM[1] = 32'h00000013; // NOP
        RAM[2] = 32'h00500113; // addi x2, x0, 5
        RAM[3] = 32'h00c00193; // addi x3, x0, 12
        RAM[4] = 32'h00310233; // add x4, x2, x3
        RAM[5] = 32'h003162b3; // or  x5, x2, x3
        RAM[6] = 32'h00317333; // and x6, x2, x3
        
        // --- HATAYI BURADA DÜZELTTİK! ---
        // Hatalı: 05402a23 (sw x20) -> Doğrusu: 04402a23 (sw x4)
        RAM[7] = 32'h04402a23; // sw  x4, 84(x0)
        // --------------------------------
        
        RAM[8] = 32'hfe210e63; // beq x2, x2, -4

        for (int i=9; i<64; i=i+1) RAM[i] = 0;
    end

    assign rd = RAM[a];
endmodule