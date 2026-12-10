`timescale 1ns/1ps
module reg_4bit_tb;
    reg        clk, rst;
    reg  [3:0] d;
    wire [3:0] q;
    reg_4bit uut (.clk(clk), .rst(rst), .d(d), .q(q));
    initial clk = 0;
    always #50 clk = ~clk;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, reg_4bit_tb);
        rst = 1; d = 4'b0000; #80;
        rst = 0; d = 4'b1010; #100;
        d = 4'b0101; #40;
        d = 4'b1111; #60;
        d = 4'b0011; #100;
        rst = 1; #60;
        $finish;
    end
endmodule
