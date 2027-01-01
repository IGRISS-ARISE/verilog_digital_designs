`timescale 1ns / 1ps

module sampler(input wire clk, reset,
               input wire signed [15:0] in_signal,
               output reg signed [15:0] out_signal
              );
  reg signed [15:0] value_reg = 16'sd0;
  reg [13:0] count = 14'd0;
  
  always@(posedge clk) begin 
    if(reset) begin
      value_reg <= 16'sd0;
      count <= 14'd0;
      out_signal <= 16'sd0;
    end
    else if(count == 14'd12499) begin 
      value_reg <= in_signal;
      out_signal <= value_reg;
      count <= 14'd0;
    end
    else 
      count <= count + 1'd1;
  end
endmodule
