`timescale 1ns / 1ps

module piso(input [3:0] p_in, input clk, input load, input reset, output reg so);
  reg [3:0] pi;
  
  always@(posedge clk) begin
    if(reset) begin
      pi <= 4'd0;
      so <= 1'b0;
    end
    else if(load) begin
      pi <= p_in;
      so <= 1'b0;
    end
    else begin
      so <= pi[0];
      pi <= {1'b0, pi[3:1]};
    end
  end
endmodule
