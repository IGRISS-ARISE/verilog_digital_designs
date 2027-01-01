`timescale 1ns / 1ps

module adc_tb();
  reg signed [15:0] ANALOG_IN;
  reg CLOCK = 1'b0;
  reg RESET;
  wire [3:0] DIGITAL_OUT;

  // Fixed port name: .clk instead of .clock
  adc a1(.clk(CLOCK), .reset(RESET), .analog_signal(ANALOG_IN), .digital_signal(DIGITAL_OUT));

  always
    #5 CLOCK = !CLOCK; // 10 ns period (100 MHz)

  // Task to apply a sample and wait the full 12,500 clock cycles
  task apply_sample(input signed [15:0] val);
    begin
      @(negedge CLOCK);
      ANALOG_IN = val;
      repeat (12500) @(posedge CLOCK);
      #1; // allow non-blocking & combinational updates to settle
      $display("t=%0t ns | ANALOG_IN=%6d | DIGITAL_OUT=%4b (unsigned=%0d, signed=%0d)",
               $time, ANALOG_IN, DIGITAL_OUT, $unsigned(DIGITAL_OUT), DIGITAL_OUT);
    end
  endtask

  initial begin
    // Apply reset cleanly across a posedge
    RESET     = 1'b1;
    ANALOG_IN = 16'sd0;
    repeat (2) @(negedge CLOCK);
    RESET     = 1'b0;

    // Test all 16 quantization levels (0 to 15), full 12,500 cycles each
    // Note: sampler outputs previous value_reg on each tick (1-sample lag)
    apply_sample(-16'sd30000); // Level 0  (< -28672)
    apply_sample(-16'sd26624); // Level 1  (-28672 to -24577)
    apply_sample(-16'sd22528); // Level 2  (-24576 to -20481)
    apply_sample(-16'sd18432); // Level 3  (-20480 to -16385)
    apply_sample(-16'sd14336); // Level 4  (-16384 to -12289)
    apply_sample(-16'sd10240); // Level 5  (-12288 to -8193)
    apply_sample(-16'sd6144);  // Level 6  (-8192 to -4097)
    apply_sample(-16'sd2048);  // Level 7  (-4096 to -1)
    apply_sample( 16'sd2048);  // Level 8  (0 to 4095)
    apply_sample( 16'sd6144);  // Level 9  (4096 to 8191)
    apply_sample( 16'sd10240); // Level 10 (8192 to 12287)
    apply_sample( 16'sd14336); // Level 11 (12288 to 16383)
    apply_sample( 16'sd18432); // Level 12 (16384 to 20479)
    apply_sample( 16'sd22528); // Level 13 (20480 to 24575)
    apply_sample( 16'sd26624); // Level 14 (24576 to 28671)
    apply_sample( 16'sd30000); // Level 15 (>= 28672)

    // Extra 12,500-cycle flush so the last sample (Level 15) appears on out_signal
    apply_sample( 16'sd30000);

    $display("t=%0t ns | ANALOG_IN=%6d | DIGITAL_OUT=%4b (%0d)",
         $time, ANALOG_IN, DIGITAL_OUT, DIGITAL_OUT);    $finish;
  end
endmodule