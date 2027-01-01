`timescale 1ns / 1ps

module adc(input wire clk, reset,
           input wire signed [15:0] analog_signal,
           output wire [3:0] digital_signal
           );
  wire signed [15:0] sampled_signal;
  wire [15:0] quantised_signal;
  
  sampler s(.clk(clk), .reset(reset), .in_signal(analog_signal), .out_signal(sampled_signal));
  quantizer q(.in_signal(sampled_signal), .out_signal(quantised_signal));
  encoder e(.in_signal(quantised_signal), .out_signal(digital_signal));
endmodule
