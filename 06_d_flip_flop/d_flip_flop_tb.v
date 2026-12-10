`timescale 1ns/1ps
module d_flip_flop_tb;
    reg  clk, rst, d;
    wire q;
    d_flip_flop uut (.clk(clk), .rst(rst), .d(d), .q(q));
    initial clk = 0;
    always #50 clk = ~clk;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, d_flip_flop_tb);
        rst = 1; d = 0; #80;
        rst = 0; d = 1; #100;
        d = 0; #40;
        d = 1; #60;
        d = 0; #100;
        rst = 1; #60;
        $finish;
    end
endmodule
