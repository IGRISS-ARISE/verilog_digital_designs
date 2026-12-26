`timescale 1ns / 1ps
module tb();
  reg  [3:0] A, B;
  reg  [2:0] OPS;
  wire [7:0] OUT;
  wire S, Z, CY, OV;

  alu uut (.a(A), .b(B), .ops(OPS), .out(OUT), .s(S), .z(Z), .ov(OV), .cy(CY));

  initial begin
    OPS = 3'b000; A = 4'b0101; B = 4'b1010; #10;
    OPS = 3'b001; A = 4'b0101; B = 4'b1010; #10;
    OPS = 3'b010; A = 4'b0101; B = 4'b1010; #10;
    OPS = 3'b011; A = 4'b0101; B = 4'b1010; #10;
    OPS = 3'b100; A = 4'b0101; B = 4'b1010; #10;
    OPS = 3'b101; A = 4'b0101; B = 4'b1010;  #10;
    OPS = 3'b110; A = 4'b0101; B = 4'b1010; #10;
    OPS = 3'b111; A = 4'b0101; B = 4'b1010; #10;
    $stop;
  end
endmodule