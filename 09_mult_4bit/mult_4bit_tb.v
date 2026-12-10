`timescale 1ns/1ps
module mult_4bit_tb;
    reg  [3:0] a, b;
    wire [7:0] prod;
    mult_4bit uut (.a(a), .b(b), .prod(prod));
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, mult_4bit_tb);
        a = 4'd3;  b = 4'd4;  #100;
        a = 4'd7;  b = 4'd5;  #100;
        a = 4'd10; b = 4'd6;  #100;
        a = 4'd15; b = 4'd15; #100;
        $finish;
    end
endmodule
