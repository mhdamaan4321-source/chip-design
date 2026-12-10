`timescale 1ns/1ps
module edge_ai_core_tb;
    reg                 clk, rst, en, clr;
    reg  signed [7:0]   a, b;
    wire signed [31:0]  result;
    wire                valid;
    integer             errors = 0;
    edge_ai_core uut (
        .clk(clk), .rst(rst), .en(en), .clr(clr),
        .a(a), .b(b), .result(result), .valid(valid)
    );
    initial clk = 0;
    always #50 clk = ~clk;
    task check_outputs;
        input signed [31:0] exp_res;
        input               exp_val;
        begin
            @(posedge clk);
            #1;
            if (result !== exp_res || valid !== exp_val) begin
                $display("[FAIL] t=%0t | got result=%0d (0x%0h), valid=%b | exp result=%0d (0x%0h), valid=%b", $time, result, result, valid, exp_res, exp_res, exp_val);
                errors = errors + 1;
            end else begin
                $display("[PASS] t=%0t | result=%0d (0x%0h), valid=%b", $time, result, result, valid);
            end
        end
    endtask
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, edge_ai_core_tb);
        rst = 1; en = 0; clr = 0; a = 8'sd0; b = 8'sd0;
        check_outputs(32'sd0, 1'b0);
        rst = 0; en = 1; a = 8'sd6; b = 8'sd4;
        check_outputs(32'sd24, 1'b1);
        a = -8'sd2; b = 8'sd5;
        check_outputs(32'sd14, 1'b1);
        en = 0; a = 8'sd12; b = 8'sd12;
        check_outputs(32'sd14, 1'b0);
        en = 1; clr = 1;
        check_outputs(32'sd0, 1'b0);
        clr = 0; a = 8'sd7; b = 8'sd3;
        check_outputs(32'sd21, 1'b1);
        if (errors == 0)
            $display("ALL SELF-CHECKS PASSED!");
        else
            $display("TOTAL ERRORS: %0d", errors);
        $finish;
    end
endmodule
