module int8_mac (
    input                        clk,
    input                        rst,
    input                        clr,
    input  signed [7:0]          a,
    input  signed [7:0]          b,
    output reg signed [31:0]     acc
);
    wire signed [15:0] prod = a * b;
    always @(posedge clk or posedge rst) begin
        if (rst)
            acc <= 32'sd0;
        else if (clr)
            acc <= 32'sd0;
        else
            acc <= acc + {{16{prod[15]}}, prod};
    end
endmodule
