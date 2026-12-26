`timescale 1ns / 1ps
module alu (input  wire [3:0] a, b,
            input  wire [2:0] ops, 
            output reg  [7:0] out, 
            output reg  s, z, ov, cy 
            );

  // 1. Why everything is inside "always @(*)"
  //    Analogy: Imagine a decision box.
  //    Every time any input (a, b or ops) changes, the box wakes up,
  //    looks at the value of ops, chooses ONE path, calculates the
  // answer ONCE, and then goes back to sleep.
  //    It does NOT loop or keep running by itself.
  //    That is exactly how real combinational hardware works -
  //    gates just sit there and react when inputs change.

  // 2. Why we use ONLY blocking assignment "=" inside always @(*)
  //    Analogy: "=" means "change it RIGHT NOW".
  //    "<= " means "change it LATER".
  //    In combinational logic we need the new value immediately
  //    so the next lines can use it. Mixing "=" and "<=" confuses the simulator (race conditions).

  // 3. Why out, s, z, ov, cy are declared as "reg"
  //    Analogy: Anything you want to change inside the decision box
  //    must be a "reg" type. Even if the circuit is combinational,
  //    Verilog forces you to use reg for signals driven by always.
  //    (wire type can only be driven by "assign")

  // 4. Why we NEVER put "=" or "<=" outside the always block
  //    Analogy: You cannot leave toys outside the decision box.
  //    Procedural assignments (= or <=) are allowed ONLY inside
  //    always or initial. Outside you must use "assign" (and only
  //    on wire type). Putting them outside is illegal and will not
  //    compile properly.

  // 5. Why we give default values at the top of always
  //    Analogy: Before choosing a toy, we first clear the table.
  //    If we forget defaults, the synthesizer may create unwanted
  //    latches (memory) because it thinks "if this case is not
  //    true, keep the old value".

  // 6. Why flags are calculated after the case
  //    Analogy: First finish the exam, then look at the paper to
  //    decide if the answer is negative or zero.
  //    If you calculate flags too early you look at the old answer.

  // ============================================================

  always @(*) begin
    out = 8'd0;
    cy  = 1'b0;
    ov  = 1'b0;
    s   = 1'b0;
    z   = 1'b0;
    case (ops)
      3'b000: begin                      
        out = a + b;                     
        cy  = out[4];                    
        ov  = (~(a[3] ^ b[3]) & (out[3] ^ a[3]));
      end
      3'b001: begin                   
        out = a - b;
        cy  = (a < b);
        ov  = ((a[3] ^ b[3]) & (out[3] ^ a[3]));
      end
      3'b010: out = a & b;         
      3'b011: out = a | b;
      3'b100: out = a ^ b;
      3'b101: out = ~a;
      3'b110: out = ~b;
      default: out = a * b; 
    endcase
    s = out[7];
    z = (out == 8'b0000_0000);
  end
endmodule