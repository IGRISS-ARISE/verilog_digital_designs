`timescale 1ns / 1ps

module test_bench();
  reg CLK, RST, PR;
  wire [3:0] Q, Q_BAR;
  
  always
    #5 CLK = ~CLK;
  // rcu(clk, q, q_bar, rst, pr);
  rcu r(.clk(CLK), .q(Q), .q_bar(Q_BAR), .rst(RST), .pr(PR));
  
  initial begin
    CLK = 1'b0;
    RST = 1'b0;
    PR = 1'b1;
    #10;
    
    RST = 1'b1;
    #160;
    
    PR = 1'b0;
    #10;
    
    PR = 1'b1;
    #50;
    $stop;
  end
endmodule
