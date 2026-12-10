module low_power_mac (
    input                     clk,
    input                     rst,
    input                     en,
    input                     clr,
    input  signed [7:0]       a,
    input  signed [7:0]       b,
    output reg signed [31:0]  acc
);
    wire signed [7:0]  a_gated = en ? a : 8'sd0;
    wire signed [7:0]  b_gated = en ? b : 8'sd0;
    wire signed [15:0] prod    = a_gated * b_gated;
    always @(posedge clk or posedge rst) begin
        if (rst)
            acc <= 32'sd0;
        else if (clr)
            acc <= 32'sd0;
        else if (en)
            acc <= acc + {{16{prod[15]}}, prod};
    end
endmodule
