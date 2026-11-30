`timescale 1ns / 1ps

module MahmutErenKepez_Testbench();
    logic        clk;
    logic        reset;
    logic [31:0] writedata, dataadr;
    logic        memwrite;

    // Top Modül
    MahmutErenKepez_Top dut(
        .clk(clk), .reset(reset), 
        .writedata(writedata), .dataadr(dataadr), .memwrite(memwrite)
    );

    // Clock Üretimi
    always begin
        clk = 1; #5; clk = 0; #5;
    end

    // Test Senaryosu
    initial begin
        reset = 1; 
        #27; // Zamanlamayı düzelttik
        reset = 0;
        
        $display("---------------------------------------------------");
        $display("Zaman | PC       | x2 (Reg[2]) | x3 (Reg[3]) | x4 (Reg[4])");
        $display("---------------------------------------------------");
    end

    // --- AJAN BLOK: İşlemcinin içini gözetle ---
    // Her Clock vurduğunda registerların durumunu ekrana basar.
    always @(posedge clk) begin
        if (!reset) begin
            $display("%4t  | %h | %d           | %d           | %d", 
                     $time, 
                     dut.riscv.pc,             // PC değeri
                     dut.riscv.dp.rf.rf[2],    // x2 değeri (5 olmalı)
                     dut.riscv.dp.rf.rf[3],    // x3 değeri (12 olmalı)
                     dut.riscv.dp.rf.rf[4]     // x4 değeri (17 olmalı)
            );
        end
    end

    // Sonuç Kontrol Bloğu
    always @(negedge clk) begin
        if(memwrite) begin
            if(dataadr === 84 && writedata === 17) begin
                $display("---------------------------------------");
                $display("TEST BASARILI (PASSED) - Sonuc: 17");
                $display("---------------------------------------");
                $stop;
            end else begin
                $display("---------------------------------------");
                $display("HATA! Beklenen: 17, Gelen: %d", writedata);
                $display("Ipucu: x2 registeri 5 olmamis gibi gorunuyor.");
                $display("---------------------------------------");
                $stop;
            end
        end
    end
endmodule