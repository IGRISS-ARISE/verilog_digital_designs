`timescale 1ns / 1ps

module full_adder(a, b, cin, cout, sum);
  input a, b, cin;
  output sum, cout;
  wire w1, w2, w3;
  
  // sum = a ^ b ^ cin
  xor o1(w1, a, b);
  xor output_sum(sum, w1, cin);
  
  // cout = (a & b) | (cin & (a ^ b))
  and a1(w2, a, b);
  and a2(w3, w1, cin);
  or carry_out(cout, w2, w3);

endmodule
