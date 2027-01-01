`timescale 1ns / 1ps

module encoder(input wire [15:0] in_signal,
               output reg [3:0] out_signal
               );
  always @(*) begin
    case (in_signal)
      16'h0001: out_signal = 4'd0;
      16'h0002: out_signal = 4'd1;
      16'h0004: out_signal = 4'd2;
      16'h0008: out_signal = 4'd3;
      16'h0010: out_signal = 4'd4;
      16'h0020: out_signal = 4'd5;
      16'h0040: out_signal = 4'd6;
      16'h0080: out_signal = 4'd7;
      16'h0100: out_signal = 4'd8;
      16'h0200: out_signal = 4'd9;
      16'h0400: out_signal = 4'd10;
      16'h0800: out_signal = 4'd11;
      16'h1000: out_signal = 4'd12;
      16'h2000: out_signal = 4'd13;
      16'h4000: out_signal = 4'd14;
      16'h8000: out_signal = 4'd15;
      default:  out_signal = 4'd0;
    endcase
  end
endmodule
