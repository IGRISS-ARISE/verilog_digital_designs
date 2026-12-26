`timescale 1ns / 1ps

module dff(q, q_bar, d, clk, rst, pr);
  input d, clk, rst, pr;  // Active low preset and reset
  output q, q_bar;
  wire ow1, ow2, ow3, ow4, ow5, ow6;
  
  nand n1 (ow1, ow4, ow2, pr);
  nand n2 (ow2, ow1, clk, rst);
  nand n3 (ow3, ow2, clk, ow4);
  nand n4 (ow4, d, ow3, rst);
  nand n5 (ow5, ow2, ow6, pr);
  nand n6 (ow6, ow3, ow5, rst);
  buf (q, ow5);
  buf (q_bar, ow6);
  
endmodule
