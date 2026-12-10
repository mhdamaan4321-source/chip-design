module mac_unit (
    input         clk,
    input         rst,
    input         clr,
    input  [3:0]  a,
    input  [3:0]  b,
    output reg [11:0] acc
);
    wire [7:0] prod = a * b;
    always @(posedge clk or posedge rst) begin
        if (rst)
            acc <= 12'd0;
        else if (clr)
            acc <= 12'd0;
        else
            acc <= acc + {{4{1'b0}}, prod};
    end
endmodule
