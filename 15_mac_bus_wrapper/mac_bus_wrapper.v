module mac_bus_wrapper (
    input  wire        clk,
    input  wire        rst,
    input  wire [4:0]  addr,
    input  wire [31:0] wdata,
    input  wire        wr_en,
    input  wire        rd_en,
    output reg  [31:0] rdata,
    output wire        done
);
    reg [31:0] reg_vec_a;
    reg [31:0] reg_vec_b;
    reg        pulse_en;
    reg        pulse_clr;

    wire signed [31:0] core_acc;
    wire               core_valid;

    // Instantiate Stage 14 4-lane parallel INT8 MAC array
    mac_array_1x4 u_core (
        .clk   (clk),
        .rst   (rst),
        .en    (pulse_en),
        .clr   (pulse_clr),
        .a0    (reg_vec_a[7:0]),
        .a1    (reg_vec_a[15:8]),
        .a2    (reg_vec_a[23:16]),
        .a3    (reg_vec_a[31:24]),
        .b0    (reg_vec_b[7:0]),
        .b1    (reg_vec_b[15:8]),
        .b2    (reg_vec_b[23:16]),
        .b3    (reg_vec_b[31:24]),
        .acc   (core_acc),
        .valid (core_valid)
    );

    assign done = core_valid;

    // Bus Write Logic
    always @(posedge clk) begin
        if (rst) begin
            reg_vec_a <= 32'd0;
            reg_vec_b <= 32'd0;
            pulse_en  <= 1'b0;
            pulse_clr <= 1'b0;
        end else begin
            // Auto-clear single-cycle control pulses
            pulse_en  <= 1'b0;
            pulse_clr <= 1'b0;

            if (wr_en) begin
                case (addr)
                    5'h00: begin
                        pulse_en  <= wdata[0];
                        pulse_clr <= wdata[1];
                    end
                    5'h04: reg_vec_a <= wdata;
                    5'h08: reg_vec_b <= wdata;
                    default: ;
                endcase
            end
        end
    end

    // Bus Read Logic
    always @(*) begin
        if (rd_en) begin
            case (addr)
                5'h04:   rdata = reg_vec_a;
                5'h08:   rdata = reg_vec_b;
                5'h0C:   rdata = core_acc;
                5'h10:   rdata = {31'd0, core_valid};
                default: rdata = 32'd0;
            endcase
        end else begin
            rdata = 32'd0;
        end
    end
endmodule