`timescale 1ns/1ps
module mux_2to1_tb;
    reg  a, b, sel;
    wire y;
    mux_2to1 uut (.a(a), .b(b), .sel(sel), .y(y));
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, mux_2to1_tb);
        a = 0; b = 1; sel = 0; #100;
        a = 0; b = 1; sel = 1; #100;
        a = 1; b = 0; sel = 0; #100;
        a = 1; b = 0; sel = 1; #100;
        a = 0; b = 0; sel = 0; #100;
        $finish;
    end
endmodule
