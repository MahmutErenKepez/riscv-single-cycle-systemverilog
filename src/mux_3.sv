`timescale 1ns / 1ps
module MahmutErenKepez_Mux3 #(parameter WIDTH = 32)(
    input  logic [WIDTH-1:0] d0, d1, d2,
    input  logic [1:0]       s,
    output logic [WIDTH-1:0] y
);
    assign y = (s == 2'b10) ? d2 : ((s == 2'b01) ? d1 : d0);
endmodule