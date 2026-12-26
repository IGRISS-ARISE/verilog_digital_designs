`timescale 1ns / 1ps 

module siso_tb();
  reg S_IN, RESET;
  reg CLK = 1'b0;
  wire SO;
  
  always #5 CLK = ~CLK;
  
  siso s(.s_in(S_IN), .clk(CLK), .reset(RESET), .so(SO));  
  
  initial begin 
    RESET = 1'b1; S_IN = 1'b0; #10; RESET = 1'b0; #5;
    S_IN = 1'b0; #10; S_IN = 1'b1; #10; S_IN = 1'b1; #10; S_IN = 1'b0; #10;
    #50;
    $finish;
  end 
endmodule