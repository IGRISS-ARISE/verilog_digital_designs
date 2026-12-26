`timescale 1ns / 1ps

module modulo_tb();
  
  reg RESET, CLK = 1'b0, DIR;
  wire [3:0] COUNT;

  always #5 CLK = ~CLK;
  
  modulo_up_down_counter  #(.low(3), .high(10)) i(.clk(CLK), .reset(RESET), .dir(DIR), .count(COUNT));
  
  initial begin
    RESET = 1'b1; DIR = 1'b0; #10; RESET = 1'b0;
    DIR = 1'b0; #80;
    DIR = 1'b1; #80;
    $stop;
  end
endmodule
