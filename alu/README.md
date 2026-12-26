# 4-Bit Arithmetic Logic Unit (ALU)

A combinational 4-bit Arithmetic Logic Unit (ALU) with an 8-bit output and four status flags (`s`, `z`, `ov`, `cy`), implemented in Verilog HDL using Vivado v2025.2.

## Modeling Style

| Module | File | Modeling Style | Details |
| --- | --- | --- | --- |
| `alu` (top) | `alu.srcs/sources_1/new/alu.v` | **Behavioral** | Implemented inside a single combinational `always @(*)` block using a `case (ops)` statement, default initializations (to avoid inferred latches), and blocking assignments (`=`). |
| `tb` (sim top) | `alu.srcs/sim_1/new/tb.v` | **Behavioral** (Testbench) | Sweeps all 8 opcodes (`3'b000`–`3'b111`) for `A = 4'b0101` and `B = 4'b1010`. |

*Note: Structural, dataflow, gate-level, and switch-level modeling are not used in this project.*

## Project Structure

```text
alu/
├── alu.xpr
├── alu.srcs/
│   ├── sources_1/new/
│   │   └── alu.v
│   └── sim_1/new/
│       └── tb.v
├── .gitignore
└── README.md
```

## Ports

- **Inputs:**
  - `a [3:0]`, `b [3:0]` — 4-bit operands
  - `ops [2:0]` — 3-bit opcode selector
- **Outputs:**
  - `out [7:0]` — 8-bit result (sized to hold the full 4×4 multiplication product)
  - `s` — Sign flag (`out[7]`)
  - `z` — Zero flag (`out == 8'b0000_0000`)
  - `ov` — 4-bit signed overflow flag (computed for addition and subtraction)
  - `cy` — Carry/borrow flag (computed for addition and subtraction)

## Operations Table

| `ops` | Operation | Expression | `cy` | `ov` |
| --- | --- | --- | --- | --- |
| `3'b000` | Addition | `a + b` | `out[4]` | `~(a[3] ^ b[3]) & (out[3] ^ a[3])` |
| `3'b001` | Subtraction | `a - b` | `a < b` (borrow) | `(a[3] ^ b[3]) & (out[3] ^ a[3])` |
| `3'b010` | Bitwise AND | `a & b` | `0` | `0` |
| `3'b011` | Bitwise OR | `a \| b` | `0` | `0` |
| `3'b100` | Bitwise XOR | `a ^ b` | `0` | `0` |
| `3'b101` | Bitwise NOT A | `~a` | `0` | `0` |
| `3'b110` | Bitwise NOT B | `~b` | `0` | `0` |
| `3'b111` (`default`) | Multiplication | `a * b` | `0` | `0` |

> **Code Notes:**
> - Because `out` is 8 bits wide, bitwise inversion (`~a`, `~b`) zero-extends the 4-bit operand to 8 bits before inverting, so `out[7:4]` becomes `4'b1111` (and `s = out[7]` becomes `1`).
> - Similarly, `s` reads bit 7 (`out[7]`), whereas `ov` evaluates 4-bit signed overflow using bits `a[3]`, `b[3]`, and `out[3]`.

## Simulation

- **Testbench:** `tb` (`alu.srcs/sim_1/new/tb.v`)
- **Inputs tested:** `A = 4'b0101` (5), `B = 4'b1010` (10) across `OPS = 3'b000` to `3'b111` (`10 ns` per operation, `80 ns` total).

## Tool & Target Info

- **EDA Tool:** AMD Xilinx Vivado v2025.2 (64-bit)
- **Target Part:** `xc7a12ticsg325-1L`
- **Timescale:** `1ns / 1ps`

## How to Run

1. Open `alu.xpr` in Vivado.
2. Click **Run Simulation → Run Behavioral Simulation**.
3. Inspect `OUT[7:0]` and flags (`S`, `Z`, `OV`, `CY`) for each `OPS` value.
