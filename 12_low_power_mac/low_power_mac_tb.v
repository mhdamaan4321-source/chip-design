`timescale 1ns/1ps
module low_power_mac_tb;
    reg                 clk, rst, en, clr;
    reg  signed [7:0]   a, b;
    wire signed [31:0]  acc;
    low_power_mac uut (.clk(clk), .rst(rst), .en(en), .clr(clr), .a(a), .b(b), .acc(acc));
    initial clk = 0;
    always #50 clk = ~clk;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, low_power_mac_tb);
        rst = 1; en = 0; clr = 0; a = 8'sd0; b = 8'sd0; #80;
        rst = 0; en = 1;
        a = 8'sd8;  b = 8'sd4;  #100;
        a = -8'sd3; b = 8'sd6;  #100;
        en = 0;
        a = 8'sd15; b = 8'sd15; #100;
        a = 8'sd20; b = 8'sd10; #100;
        en = 1;
        a = 8'sd5;  b = 8'sd2;  #100;
        $finish;
    end
endmodule
