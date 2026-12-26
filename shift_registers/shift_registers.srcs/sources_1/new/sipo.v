`timescale 1ns / 1ps

module sipo(input s_in, input clk,  input reset, output reg [3:0] po);
  
  always@(posedge clk) begin
    if(reset) begin
      po <= 4'd0;
    end 
    else begin
      po <= {s_in, po[3:1]} ;
    end
  end
  
endmodule