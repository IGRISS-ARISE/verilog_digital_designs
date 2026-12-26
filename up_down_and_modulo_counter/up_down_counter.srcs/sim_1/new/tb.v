`timescale 1ns / 1ps

module tb();
  reg RESET, CLK = 1'b0, DIR;
  wire [3:0] COUNT;

  always #5 CLK = ~CLK;
  
  up_down_counter i(.clk(CLK), .reset(RESET), .dir(DIR), .count(COUNT));
  
  initial begin
    RESET = 1'b1; #10; RESET = 1'b0;
    DIR = 1'b0; #60;
    DIR = 1'b1; #60;
    $stop;
  end
endmodule
