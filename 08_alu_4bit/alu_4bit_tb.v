`timescale 1ns/1ps
module alu_4bit_tb;
    reg  [3:0] a, b;
    reg  [1:0] op;
    wire [4:0] result;
    alu_4bit uut (.a(a), .b(b), .op(op), .result(result));
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, alu_4bit_tb);
        a = 4'd6;  b = 4'd3;  op = 2'b00; #100;
        a = 4'd9;  b = 4'd4;  op = 2'b01; #100;
        a = 4'hC;  b = 4'hA;  op = 2'b10; #100;
        a = 4'hC;  b = 4'hA;  op = 2'b11; #100;
        $finish;
    end
endmodule
