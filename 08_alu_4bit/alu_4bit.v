module alu_4bit (
    input  [3:0] a,
    input  [3:0] b,
    input  [1:0] op,
    output reg [4:0] result
);
    always @(*) begin
        case (op)
            2'b00: result = a + b;
            2'b01: result = a - b;
            2'b10: result = {1'b0, (a & b)};
            2'b11: result = {1'b0, (a | b)};
            default: result = 5'b00000;
        endcase
    end
endmodule
