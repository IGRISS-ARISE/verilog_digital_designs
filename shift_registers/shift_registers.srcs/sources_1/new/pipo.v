`timescale 1ns / 1ps

module pipo(input [3:0] p_in, input clk, input reset, output reg [3:0] po);

  always@(posedge clk) begin
    if(reset) begin
      po <= 4'd0;
    end
    else begin
      po <= p_in;
    end
  end
endmodule
