`timescale 1ns / 1ps 

module piso_tb();
  reg [3:0] P_IN;
  reg RESET, LOAD;
  reg CLK = 1'b0;
  wire SO;
  
  always #5 CLK = ~CLK;
  
  piso ps(.p_in(P_IN), .clk(CLK), .load(LOAD), .reset(RESET), .so(SO));  
  
  initial begin 
    RESET = 1'b1; P_IN = 4'b0000; LOAD = 1'b0; #10; RESET = 1'b0; #5;
    LOAD = 1'b1; P_IN = 4'b1010; #10; LOAD = 1'b0; #40;
    LOAD = 1'b1; P_IN = 4'b1001; #10; LOAD = 1'b0; #50;
    $finish;
  end 
endmodule