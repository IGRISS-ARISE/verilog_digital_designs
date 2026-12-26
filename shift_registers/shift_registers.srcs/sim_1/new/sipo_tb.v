`timescale 1ns / 1ps 

module sipo_tb();
  reg S_IN, RESET;
  reg CLK = 1'b0;
  wire [3:0] PO;
  
  always #5 CLK = ~CLK;
  
  sipo sp(.s_in(S_IN), .clk(CLK), .reset(RESET), .po(PO));  
  
  initial begin 
    RESET = 1'b1; S_IN = 1'b0; #10; RESET = 1'b0; #5;
    S_IN = 1'b0; #10; S_IN = 1'b1; #10; S_IN = 1'b1; #10; S_IN = 1'b0; #10;
    #50;
    $finish;
  end 
endmodule