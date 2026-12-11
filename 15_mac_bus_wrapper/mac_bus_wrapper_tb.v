`timescale 1ns/1ps
module mac_bus_wrapper_tb;
    reg         clk, rst, wr_en, rd_en;
    reg  [4:0]  addr;
    reg  [31:0] wdata;
    wire [31:0] rdata;
    wire        done;
    integer     errors = 0;

    mac_bus_wrapper uut (
        .clk(clk), .rst(rst), .addr(addr),
        .wdata(wdata), .wr_en(wr_en), .rd_en(rd_en),
        .rdata(rdata), .done(done)
    );

    always #5 clk = ~clk;

    task bus_write(input [4:0] a, input [31:0] d);
        begin
            @(negedge clk);
            addr = a; wdata = d; wr_en = 1'b1; rd_en = 1'b0;
            @(posedge clk); #1;
            wr_en = 1'b0;
        end
    endtask

    initial begin
        $dumpfile("mac_bus_wrapper.vcd");
        $dumpvars(0, mac_bus_wrapper_tb);
        clk = 0; rst = 1; wr_en = 0; rd_en = 0; addr = 0; wdata = 0;
        #12; rst = 0;

        // 1. Load VEC_A = {4, 3, 2, 1} and VEC_B = {8, 7, 6, 5} -> dot = 70
        bus_write(5'h04, {8'sd4, 8'sd3, 8'sd2, 8'sd1});
        bus_write(5'h08, {8'sd8, 8'sd7, 8'sd6, 8'sd5});

        // 2. Trigger MAC start (CTRL bit 0 = 1)
        bus_write(5'h00, 32'h0000_0001);
        @(posedge clk); #1; // Wait 1 cycle for core execution

        // 3. Read ACC_OUT (0x0C) and STATUS (0x10)
        addr = 5'h0C; rd_en = 1'b1; #1;
        if ($signed(rdata) !== 32'sd70) begin $display("[FAIL] Expected ACC=70, got %0d", $signed(rdata)); errors = errors + 1; end
        addr = 5'h10; #1;
        if (rdata[0] !== 1'b1) begin $display("[FAIL] Expected STATUS done=1, got %0b", rdata[0]); errors = errors + 1; end
        rd_en = 1'b0;

        // 4. Load signed negative vectors: A = {5, -4, 3, -2}, B = {-1, 2, -5, 10} -> dot = -48 -> acc = 22
        bus_write(5'h04, {8'sd5, -8'sd4, 8'sd3, -8'sd2});
        bus_write(5'h08, {-8'sd1, 8'sd2, -8'sd5, 8'sd10});
        bus_write(5'h00, 32'h0000_0001);
        @(posedge clk); #1;

        addr = 5'h0C; rd_en = 1'b1; #1;
        if ($signed(rdata) !== 32'sd22) begin $display("[FAIL] Expected ACC=22, got %0d", $signed(rdata)); errors = errors + 1; end
        rd_en = 1'b0;

        // 5. Clear accumulator (CTRL bit 1 = 1)
        bus_write(5'h00, 32'h0000_0002);
        @(posedge clk); #1;
        addr = 5'h0C; rd_en = 1'b1; #1;
        if ($signed(rdata) !== 32'sd0) begin $display("[FAIL] Expected cleared ACC=0, got %0d", $signed(rdata)); errors = errors + 1; end
        rd_en = 1'b0;

        if (errors == 0) $display("[PASS] Stage 15 mac_bus_wrapper verified! Memory-mapped register writes, reads, signed dot-product & clear all passed.");
        else $display("[FAIL] Total errors: %0d", errors);
        $finish;
    end
endmodule