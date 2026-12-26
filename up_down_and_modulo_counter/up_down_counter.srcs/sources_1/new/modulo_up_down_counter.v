`timescale 1ns / 1ps

module modulo_up_down_counter #(parameter low  = 4'd5, parameter high = 4'd12)(
    input clk, input reset, input dir, output reg [3:0] count
    );
    
    always @(posedge clk) begin
        if (reset)
          count <= low;
        else begin
            case (dir)
              1'b0: begin
                if (count == low)
                  count <= high;
                else
                  count <= count - 1'b1;
            end
              1'b1: begin
                if (count == high)
                  count <= low;
                else
                  count <= count + 1'b1;
            end
            endcase
        end
      end
endmodule