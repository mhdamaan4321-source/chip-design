module mac_ip_top #(
    parameter integer DATA_W = 8,
    parameter integer ACC_W  = 32
)(
    input  wire               clk,
    input  wire               rst,
    input  wire [4:0]         addr,
    input  wire [ACC_W-1:0]   wdata,
    input  wire               wr_en,
    input  wire               rd_en,
    output wire [ACC_W-1:0]   rdata,
    output wire               done
);
    // Top-level commercial-ready IP wrapper around Stage 15 bus interface
    mac_bus_wrapper u_bus_core (
        .clk   (clk),
        .rst   (rst),
        .addr  (addr),
        .wdata (wdata),
        .wr_en (wr_en),
        .rd_en (rd_en),
        .rdata (rdata),
        .done  (done)
    );
endmodule