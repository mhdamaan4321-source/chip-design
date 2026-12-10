`timescale 1ns/1ps
module int8_mac_tb;
    reg                 clk, rst, clr;
    reg  signed [7:0]   a, b;
    wire signed [31:0]  acc;
    int8_mac uut (.clk(clk), .rst(rst), .clr(clr), .a(a), .b(b), .acc(acc));
    initial clk = 0;
    always #50 clk = ~clk;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, int8_mac_tb);
        rst = 1; clr = 0; a = 8'sd0; b = 8'sd0; #80;
        rst = 0;
        a = 8'sd10;  b = 8'sd3;   #100;
        a = -8'sd4;  b = 8'sd5;   #100;
        a = -8'sd6;  b = -8'sd2;  #100;
        clr = 1; #100;
        clr = 0; a = 8'sd12;  b = -8'sd3;  #100;
        $finish;
    end
endmodule
