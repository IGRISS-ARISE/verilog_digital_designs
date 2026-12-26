`timescale 1ns / 1ps

module rcu(clk, q, q_bar, rst, pr);
  input clk, rst, pr;
  output [3:0] q;
  output [3:0] q_bar;
  
  // dff(q, q_bar, d, clk, rst, pr);
    dff d1(.q(q[0]), .q_bar(q_bar[0]), .d(q_bar[0]), .clk(clk), .rst(rst), .pr(pr));
    dff d2(.q(q[1]), .q_bar(q_bar[1]), .d(q_bar[1]), .clk(q_bar[0]), .rst(rst), .pr(pr));
    dff d3(.q(q[2]), .q_bar(q_bar[2]), .d(q_bar[2]), .clk(q_bar[1]), .rst(rst), .pr(pr));
    dff d4(.q(q[3]), .q_bar(q_bar[3]), .d(q_bar[3]), .clk(q_bar[2]), .rst(rst), .pr(pr));
endmodule
