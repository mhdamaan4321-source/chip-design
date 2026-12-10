module edge_ai_core (
    input                        clk,
    input                        rst,
    input                        en,
    input                        clr,
    input  signed [7:0]          a,
    input  signed [7:0]          b,
    output signed [31:0]         result,
    output reg                   valid
);
    wire signed [7:0]  a_gated = en ? a : 8'sd0;
    wire signed [7:0]  b_gated = en ? b : 8'sd0;
    wire signed [15:0] prod    = a_gated * b_gated;
    reg  signed [31:0] acc_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            acc_reg <= 32'sd0;
            valid   <= 1'b0;
        end else if (clr) begin
            acc_reg <= 32'sd0;
            valid   <= 1'b0;
        end else if (en) begin
            acc_reg <= acc_reg + {{16{prod[15]}}, prod};
            valid   <= 1'b1;
        end else begin
            valid   <= 1'b0;
        end
    end
    assign result = acc_reg;
endmodule
