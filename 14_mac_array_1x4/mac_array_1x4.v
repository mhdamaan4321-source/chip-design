module mac_array_1x4 (
    input  wire        clk,
    input  wire        rst,
    input  wire        en,
    input  wire        clr,
    input  wire signed [7:0] a0, a1, a2, a3,
    input  wire signed [7:0] b0, b1, b2, b3,
    output reg  signed [31:0] acc,
    output reg         valid
);
    // Low-power input gating: freeze switching when en = 0
    wire signed [7:0] ga0 = en ? a0 : 8'sd0;
    wire signed [7:0] ga1 = en ? a1 : 8'sd0;
    wire signed [7:0] ga2 = en ? a2 : 8'sd0;
    wire signed [7:0] ga3 = en ? a3 : 8'sd0;
    wire signed [7:0] gb0 = en ? b0 : 8'sd0;
    wire signed [7:0] gb1 = en ? b1 : 8'sd0;
    wire signed [7:0] gb2 = en ? b2 : 8'sd0;
    wire signed [7:0] gb3 = en ? b3 : 8'sd0;

    // 4 parallel signed 8x8 -> 16-bit products
    wire signed [15:0] p0 = ga0 * gb0;
    wire signed [15:0] p1 = ga1 * gb1;
    wire signed [15:0] p2 = ga2 * gb2;
    wire signed [15:0] p3 = ga3 * gb3;

    // Parallel adder tree (sign-extended to 18 bits to prevent overflow)
    wire signed [17:0] dot_sum = {{2{p0[15]}}, p0} + {{2{p1[15]}}, p1} + {{2{p2[15]}}, p2} + {{2{p3[15]}}, p3};

    always @(posedge clk) begin
        if (rst || clr) begin
            acc   <= 32'sd0;
            valid <= 1'b0;
        end else if (en) begin
            acc   <= acc + {{14{dot_sum[17]}}, dot_sum};
            valid <= 1'b1;
        end else begin
            valid <= 1'b0;
        end
    end
endmodule
