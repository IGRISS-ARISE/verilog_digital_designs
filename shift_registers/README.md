# 4-Bit Shift Registers (SISO, SIPO, PISO, PIPO)

A collection of all four fundamental 4-bit shift register architectures implemented in Verilog HDL with individual testbenches in Vivado v2025.2.

## Modeling Style

| Module | File | Modeling Style | Details |
| --- | --- | --- | --- |
| `siso` | `shift_registers.srcs/sources_1/new/siso.v` | **Behavioral** | Synchronous `always @(posedge clk)` block with active-high `reset` and right-shift concatenation `{s_in, si[3:1]}`. |
| `sipo` | `shift_registers.srcs/sources_1/new/sipo.v` | **Behavioral** | Synchronous `always @(posedge clk)` block with active-high `reset` and right-shift concatenation `{s_in, po[3:1]}`. |
| `piso` | `shift_registers.srcs/sources_1/new/piso.v` | **Behavioral** | Synchronous `always @(posedge clk)` block with active-high `reset`, parallel `load`, and right-shift `{1'b0, pi[3:1]}`. |
| `pipo` (top) | `shift_registers.srcs/sources_1/new/pipo.v` | **Behavioral** | Synchronous `always @(posedge clk)` block with active-high `reset` and parallel load `po <= p_in`. |
| `siso_tb`, `sipo_tb`, `piso_tb`, `pipo_tb` | `shift_registers.srcs/sim_1/new/` | **Behavioral** (Testbenches) | One dedicated testbench per shift register mode (10 ns clock). |

*Note: Structural, dataflow, gate-level, and switch-level modeling are not used in this project.*

## Project Structure

```text
shift_registers/
├── shift_registers.xpr
├── shift_registers.srcs/
│   ├── sources_1/new/
│   │   ├── pipo.v
│   │   ├── piso.v
│   │   ├── sipo.v
│   │   └── siso.v
│   └── sim_1/new/
│       ├── pipo_tb.v
│       ├── piso_tb.v
│       ├── sipo_tb.v
│       └── siso_tb.v
├── .gitignore
└── README.md
```

## Module Summary

| Register | Full Name | Inputs | Output | Operation |
| --- | --- | --- | --- | --- |
| `siso` | Serial-In Serial-Out | `s_in`, `clk`, `reset` | `so` | Shifts `s_in` into MSB (`si[3]`), shifting right each clock and outputting `si[0]` to `so`. |
| `sipo` | Serial-In Parallel-Out | `s_in`, `clk`, `reset` | `po [3:0]` | Shifts `s_in` into MSB (`po[3]`), exposing all 4 stored bits on `po`. |
| `piso` | Parallel-In Serial-Out | `p_in [3:0]`, `clk`, `load`, `reset` | `so` | When `load = 1`, captures `p_in` (and clears `so` to `0`); when `load = 0`, shifts right filling with `0` and outputting `pi[0]` to `so`. |
| `pipo` | Parallel-In Parallel-Out | `p_in [3:0]`, `clk`, `reset` | `po [3:0]` | Captures all 4 bits of `p_in` into `po` on every rising clock edge when not in reset. |

All four modules use **synchronous active-high reset** and **non-blocking assignments (`<=`)**.

## Simulation

Each testbench uses a `10 ns` clock (`always #5 CLK = ~CLK;`):
- **`siso_tb` (default sim top):** shifts serial sequence `0, 1, 1, 0` into `siso`, then waits `50 ns` to observe serial output.
- **`sipo_tb`:** shifts serial sequence `0, 1, 1, 0` into `sipo`, then holds for `50 ns`.
- **`piso_tb`:** parallel-loads `4'b1010` and shifts out for `40 ns`, then loads `4'b1001` and shifts out for `50 ns`.
- **`pipo_tb`:** applies `4'b1010`, `4'b1001`, and `4'b1100` on consecutive clock cycles.

## Tool & Target Info

- **EDA Tool:** AMD Xilinx Vivado v2025.2 (64-bit)
- **Target Part:** `xc7a12ticsg325-1L`
- **Timescale:** `1ns / 1ps`

## How to Run

1. Open `shift_registers.xpr` in Vivado.
2. Right-click the desired testbench (`siso_tb`, `sipo_tb`, `piso_tb`, or `pipo_tb`) in **Simulation Sources** and select **Set as Top**.
3. Click **Run Simulation → Run Behavioral Simulation**.
