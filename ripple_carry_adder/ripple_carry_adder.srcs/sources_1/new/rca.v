`timescale 1ns / 1ps

module rca(a, b, cin, cout, sum);
  input [3:0] a, b;
  input cin;
  wire c1_out, c2_out, c3_out;
  output cout;
  
  output [3:0] sum;
  full_adder f0(a[0], b[0], cin, c1_out, sum[0]);
  full_adder f1(a[1], b[1], c1_out, c2_out, sum[1]);
  full_adder f2(a[2], b[2], c2_out, c3_out, sum[2]);
  full_adder f3(a[3], b[3], c3_out, cout, sum[3]);

endmodule
