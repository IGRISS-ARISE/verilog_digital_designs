`timescale 1ns / 1ps 

module pipo_tb();
  reg [3:0] P_IN;
  reg RESET;
  reg CLK = 1'b0;
  wire [3:0] PO;
  
  always #5 CLK = ~CLK;
  
  pipo p(.p_in(P_IN), .clk(CLK), .reset(RESET), .po(PO));  
  
  initial begin 
    RESET = 1'b1; P_IN = 4'b0000; #10; RESET = 1'b0;
    P_IN = 4'b1010; #10;
    P_IN = 4'b1001; #10;
    P_IN = 4'b1100; #20;
    $finish;
  end 
endmodule