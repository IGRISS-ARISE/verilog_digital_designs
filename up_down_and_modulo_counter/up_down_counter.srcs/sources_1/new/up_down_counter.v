`timescale 1ns / 1ps

module up_down_counter(input clk, input reset, input dir, output reg [3:0] count);

  always@(posedge clk)
    if(reset)
      count = 4'd0;
    else 
      case(dir)
        1'b0: count = count - 1'b1;
        default: count = count + 1'b1;
      endcase
endmodule
