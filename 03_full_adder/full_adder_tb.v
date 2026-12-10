`timescale 1ns/1ps
module full_adder_tb;
reg a, b, cin;
wire sum, cout;
full_adder uut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
initial begin
$dumpfile("wave.vcd");
$dumpvars(0, full_adder_tb);
a = 0; b = 0; cin = 0; #100;
a = 0; b = 0; cin = 1; #100;
a = 0; b = 1; cin = 0; #100;
a = 0; b = 1; cin = 1; #100;
a = 1; b = 0; cin = 0; #100;
a = 1; b = 0; cin = 1; #100;
a = 1; b = 1; cin = 0; #100;
a = 1; b = 1; cin = 1; #100;
a = 0; b = 0; cin = 0; #100;
$finish;
end
endmodule
