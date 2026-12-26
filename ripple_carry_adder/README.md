# 4-Bit Ripple Carry Adder

A 4-bit ripple carry adder implemented in Verilog HDL using gate-level full adders in Vivado v2025.2.

## Modeling Style

| Module | File | Modeling Style | Details |
| --- | --- | --- | --- |
| `rca` (top) | `ripple_carry_adder.srcs/sources_1/new/rca.v` | **Structural** | Instantiates four `full_adder` modules (`f0`–`f3`) chained via internal carry wires `c1_out`, `c2_out`, and `c3_out`. |
| `full_adder` | `ripple_carry_adder.srcs/sources_1/new/full_adder.v` | **Gate-level** | Built exclusively from Verilog built-in gate primitives: two `xor` gates, two `and` gates, and one `or` gate. |
| `tb` | `ripple_carry_adder.srcs/sim_1/new/tb.v` | **Behavioral** (Testbench) | Drives test vectors, logs results via `$monitor`, and dumps VCD waveforms to `rca_waves.vcd`. |

*Note: Dataflow and switch-level modeling are not used in this project.*

## Project Structure

```text
ripple_carry_adder/
├── ripple_carry_adder.xpr
├── ripple_carry_adder.srcs/
│   ├── sources_1/new/
│   │   ├── full_adder.v
│   │   └── rca.v
│   └── sim_1/new/
│       └── tb.v
├── .gitignore
└── README.md
```

## Module Details

### `full_adder`
- **Inputs:** `a`, `b`, `cin`
- **Outputs:** `sum`, `cout`
- **Logic:**
  - `sum = (a ^ b) ^ cin` (`xor` primitives `o1`, `output_sum`)
  - `cout = (a & b) | (cin & (a ^ b))` (`and` primitives `a1`, `a2`; `or` primitive `carry_out`)

### `rca` (Top Module)
- **Inputs:** `a [3:0]`, `b [3:0]`, `cin`
- **Outputs:** `sum [3:0]`, `cout`
- **Architecture:** Four cascaded 1-bit `full_adder` stages where each stage's `cout` ripples into the next stage's `cin`.

## Simulation

- **Testbench:** `tb` (`ripple_carry_adder.srcs/sim_1/new/tb.v`)
- **Waveform dump:** `$dumpfile("rca_waves.vcd")` (ignored by `.gitignore`)
- **Test vectors (10 ns each):**
  | `A` | `B` | `Cin` | Expected `{Cout, Sum}` |
  | --- | --- | --- | --- |
  | `4'b1011` (11) | `4'b0110` (6) | `0` | `5'b10001` (`Cout=1, Sum=1`) |
  | `4'b0101` (5) | `4'b0011` (3) | `1` | `5'b01001` (`Cout=0, Sum=9`) |
  | `4'b0000` (0) | `4'b0000` (0) | `0` | `5'b00000` (`Cout=0, Sum=0`) |
  | `4'b1111` (15) | `4'b1111` (15) | `1` | `5'b11111` (`Cout=1, Sum=15`) |
  | `4'b1111` (15) | `4'b0000` (0) | `1` | `5'b10000` (`Cout=1, Sum=0`) |

## Tool & Target Info

- **EDA Tool:** AMD Xilinx Vivado v2025.2 (64-bit)
- **Target Part:** `xc7a12ticsg325-1L`
- **Timescale:** `1ns / 1ps`

## How to Run

1. Open `ripple_carry_adder.xpr` in Vivado.
2. In the **Flow Navigator**, click **Run Simulation → Run Behavioral Simulation**.
3. Check the waveform and console output from `$monitor`.
