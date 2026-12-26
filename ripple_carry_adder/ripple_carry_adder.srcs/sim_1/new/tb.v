`timescale 1ns / 1ps

module tb();
    reg [3:0] A, B;
    reg C_IN;

    wire [3:0] SUM;
    wire C_OUT;

    rca r1 (.a(A), .b(B), .cin(C_IN), .cout(C_OUT), .sum(SUM));

    initial begin
        // Enable waveform dumping
        $dumpfile("rca_waves.vcd");
        $dumpvars(0, tb);
        // Monitor console output whenever an input/output changes
        $monitor("Time=%0t | A=%b (%0d)  B=%b (%0d)  Cin=%b | Cout=%b  Sum=%b (%0d)", 
                 $time, A, A, B, B, C_IN, C_OUT, SUM, SUM);
        A = 4'b1011; B = 4'b0110; C_IN = 1'b0; #10;
        A = 4'b0101; B = 4'b0011; C_IN = 1'b1; #10;
        A = 4'b0000; B = 4'b0000; C_IN = 1'b0; #10;
        A = 4'b1111; B = 4'b1111; C_IN = 1'b1; #10;
        A = 4'b1111; B = 4'b0000; C_IN = 1'b1; #10;
        $finish;
    end

endmodule