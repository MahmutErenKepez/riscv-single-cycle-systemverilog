`timescale 1ns / 1ps
module MahmutErenKepez_RegFile(
    input  logic        clk,
    input  logic        we3,
    input  logic [4:0]  ra1, ra2, wa3,
    input  logic [31:0] wd3,
    output logic [31:0] rd1, rd2
);
    logic [31:0] rf[31:0];

    // Simülasyonun başında registerları temizle (X durumunu önler)
    initial begin
        for (int i=0; i<32; i++) rf[i] = 0;
    end

    // --- SENDEKİ HATA MUHTEMELEN BURADAYDI ---
    // Asenkron Okuma Mantığı (Her an okuyabilir)
    always_comb begin
        // 1. Kapı (rs1) - Kaynak 1
        rd1 = (ra1 != 0) ? rf[ra1] : 0;
        
        // 2. Kapı (rs2) - Kaynak 2 (BURASI ÇALIŞMIYORDU!)
        // 'sw' komutu veriyi buradan çeker.
        rd2 = (ra2 != 0) ? rf[ra2] : 0;
    end

    // Senkron Yazma Mantığı (Sadece saat vurduğunda yazar)
    always_ff @(posedge clk) begin
        if (we3) rf[wa3] <= wd3;
    end
endmodule