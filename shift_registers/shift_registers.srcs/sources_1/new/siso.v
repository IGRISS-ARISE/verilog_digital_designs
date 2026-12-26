`timescale 1ns / 1ps

module siso(input s_in, input clk,  input reset, output reg so);
  reg [3:0] si;
  
  always@(posedge clk) begin
    if(reset) begin
      si <= 4'd0;
      so <= 1'b0;
    end 
    else begin
      so <= si[0];
      si <= {s_in, si[3:1]};
    end
  end
  
endmodule
