`timescale 1ns/1ps
module mac_unit_tb;
    reg        clk, rst, clr;
    reg  [3:0] a, b;
    wire [11:0] acc;
    mac_unit uut (.clk(clk), .rst(rst), .clr(clr), .a(a), .b(b), .acc(acc));
    initial clk = 0;
    always #50 clk = ~clk;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, mac_unit_tb);
        rst = 1; clr = 0; a = 4'd0; b = 4'd0; #80;
        rst = 0;
        a = 4'd2; b = 4'd3; #100;
        a = 4'd4; b = 4'd5; #100;
        a = 4'd3; b = 4'd2; #100;
        clr = 1; #100;
        clr = 0; a = 4'd5; b = 4'd4; #100;
        $finish;
    end
endmodule
