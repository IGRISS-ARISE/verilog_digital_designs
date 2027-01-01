`timescale 1ns / 1ps

module quantizer(input wire signed [15:0] in_signal,
                 output reg [15:0] out_signal
                );
  always@(*) begin
    if(in_signal < -16'sd28672) 
      out_signal = 16'b0000_0000_0000_0001; // Level 0
    else if (in_signal < -16'sd24576) 
      out_signal = 16'b0000_0000_0000_0010; // Level 1
    else if (in_signal < -16'sd20480) 
      out_signal = 16'b0000_0000_0000_0100; // Level 2
    else if (in_signal < -16'sd16384) 
      out_signal = 16'b0000_0000_0000_1000; // Level 3
    else if (in_signal < -16'sd12288) 
      out_signal = 16'b0000_0000_0001_0000; // Level 4
    else if (in_signal < -16'sd8192)  
      out_signal = 16'b0000_0000_0010_0000; // Level 5
    else if (in_signal < -16'sd4096)  
      out_signal = 16'b0000_0000_0100_0000; // Level 6
    else if (in_signal <  16'sd0)     
      out_signal = 16'b0000_0000_1000_0000; // Level 7
    else if (in_signal <  16'sd4096)  
      out_signal = 16'b0000_0001_0000_0000; // Level 8
    else if (in_signal <  16'sd8192)  
      out_signal = 16'b0000_0010_0000_0000; // Level 9
    else if (in_signal <  16'sd12288) 
      out_signal = 16'b0000_0100_0000_0000; // Level 10
    else if (in_signal <  16'sd16384)  
      out_signal = 16'b0000_1000_0000_0000; // Level 11
    else if (in_signal <  16'sd20480) 
      out_signal = 16'b0001_0000_0000_0000; // Level 12
    else if (in_signal <  16'sd24576) 
      out_signal = 16'b0010_0000_0000_0000; // Level 13
    else if (in_signal <  16'sd28672) 
      out_signal = 16'b0100_0000_0000_0000; // Level 14
    else                              
      out_signal = 16'b1000_0000_0000_0000; // Level 15
  end
endmodule