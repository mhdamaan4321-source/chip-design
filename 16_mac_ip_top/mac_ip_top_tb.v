`timescale 1ns/1ps
module mac_ip_top_tb;
    reg         clk, rst, wr_en, rd_en;
    reg  [4:0]  addr;
    reg  [31:0] wdata;
    wire [31:0] rdata;
    wire        done;
    integer     errors = 0;

    mac_ip_top #(.DATA_W(8), .ACC_W(32)) uut (
        .clk(clk), .rst(rst), .addr(addr),
        .wdata(wdata), .wr_en(wr_en), .rd_en(rd_en),
        .rdata(rdata), .done(done)
    );

    always #5 clk = ~clk;

    task write_reg(input [4:0] a, input [31:0] d);
        begin
            @(negedge clk);
            addr = a; wdata = d; wr_en = 1'b1; rd_en = 1'b0;
            @(posedge clk); #1;
            wr_en = 1'b0;
        end
    endtask

    initial begin
        $dumpfile("mac_ip_top.vcd");
        $dumpvars(0, mac_ip_top_tb);
        clk = 0; rst = 1; wr_en = 0; rd_en = 0; addr = 0; wdata = 0;
        #12; rst = 0;

        // Test parameterized top-level IP: [2, 2, 2, 2] . [3, 3, 3, 3] = 24
        write_reg(5'h04, {8'sd2, 8'sd2, 8'sd2, 8'sd2});
        write_reg(5'h08, {8'sd3, 8'sd3, 8'sd3, 8'sd3});
        write_reg(5'h00, 32'h0000_0001);
        @(posedge clk); #1;

        addr = 5'h0C; rd_en = 1'b1; #1;
        if ($signed(rdata) !== 32'sd24 || done !== 1'b1) begin
            $display("[FAIL] Expected ACC=24 and done=1, got ACC=%0d done=%0b", $signed(rdata), done);
            errors = errors + 1;
        end
        rd_en = 1'b0;

        if (errors == 0) $display("[PASS] Stage 16 mac_ip_top verified! Parameterized top-level IP wrapper ready.");
        else $display("[FAIL] Total errors: %0d", errors);
        $finish;
    end
endmodule