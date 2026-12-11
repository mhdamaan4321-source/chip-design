`timescale 1ns/1ps
module mac_array_1x4_tb;
    reg clk, rst, en, clr;
    reg signed [7:0] a0, a1, a2, a3;
    reg signed [7:0] b0, b1, b2, b3;
    wire signed [31:0] acc;
    wire valid;
    integer errors = 0;

    mac_array_1x4 uut (
        .clk(clk), .rst(rst), .en(en), .clr(clr),
        .a0(a0), .a1(a1), .a2(a2), .a3(a3),
        .b0(b0), .b1(b1), .b2(b2), .b3(b3),
        .acc(acc), .valid(valid)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("mac_array_1x4.vcd");
        $dumpvars(0, mac_array_1x4_tb);
        clk = 0; rst = 1; en = 0; clr = 0;
        a0 = 0; a1 = 0; a2 = 0; a3 = 0;
        b0 = 0; b1 = 0; b2 = 0; b3 = 0;
        #12; rst = 0;

        // Cycle 1: [1, 2, 3, 4] . [5, 6, 7, 8] = 70
        @(negedge clk); en = 1; a0=1; a1=2; a2=3; a3=4; b0=5; b1=6; b2=7; b3=8;
        @(posedge clk); #1;
        if (acc !== 32'sd70 || valid !== 1'b1) begin $display("[FAIL] C1 expected 70, got %0d", acc); errors = errors + 1; end

        // Cycle 2: [-2, 3, -4, 5] . [10, -5, 2, -1] = -48 -> 70 - 48 = 22
        @(negedge clk); a0=-2; a1=3; a2=-4; a3=5; b0=10; b1=-5; b2=2; b3=-1;
        @(posedge clk); #1;
        if (acc !== 32'sd22 || valid !== 1'b1) begin $display("[FAIL] C2 expected 22, got %0d", acc); errors = errors + 1; end

        // Cycle 3: Low-power idle hold (en = 0 -> acc stays 22, valid = 0)
        @(negedge clk); en = 0; a0=50; a1=50; b0=50; b1=50;
        @(posedge clk); #1;
        if (acc !== 32'sd22 || valid !== 1'b0) begin $display("[FAIL] Idle hold failed, got %0d", acc); errors = errors + 1; end

        // Cycle 4: Clear accumulator
        @(negedge clk); clr = 1;
        @(posedge clk); #1;
        if (acc !== 32'sd0 || valid !== 1'b0) begin $display("[FAIL] Clear failed, got %0d", acc); errors = errors + 1; end

        if (errors == 0) $display("[PASS] Stage 14 mac_array_1x4 verified! 4X parallel dot-product, signed INT8, low-power hold & clear all passed.");
        else $display("[FAIL] Total errors: %0d", errors);
        $finish;
    end
endmodule