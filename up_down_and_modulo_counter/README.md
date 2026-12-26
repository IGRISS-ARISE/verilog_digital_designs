# Up/Down and Modulo Up/Down Counters

Two synchronous 4-bit bidirectional counter designs in Verilog HDL developed in Vivado v2025.2: a standard 4-bit up/down counter and a parameterized modulo up/down counter with configurable lower and upper bounds.

## Modeling Style

| Module | File | Modeling Style | Details |
| --- | --- | --- | --- |
| `modulo_up_down_counter` (top) | `up_down_counter.srcs/sources_1/new/modulo_up_down_counter.v` | **Behavioral** | Parameterized synchronous `always @(posedge clk)` block with `if`/`else` and `case (dir)` using non-blocking assignments (`<=`). |
| `up_down_counter` | `up_down_counter.srcs/sources_1/new/up_down_counter.v` | **Behavioral** | Synchronous `always @(posedge clk)` block with `if`/`else` and `case (dir)` for 4-bit wrap-around counting. |
| `modulo_tb` (sim top) | `up_down_counter.srcs/sim_1/new/modulo_tb.v` | **Behavioral** (Testbench) | Instantiates `modulo_up_down_counter` with `#(.low(3), .high(10))`. |
| `tb` | `up_down_counter.srcs/sim_1/new/tb.v` | **Behavioral** (Testbench) | Instantiates `up_down_counter` and exercises reset, down-counting, and up-counting. |

*Note: Structural, dataflow, gate-level, and switch-level modeling are not used in this project.*

## Project Structure

```text
up_down_and_modulo_counter/
├── up_down_counter.xpr
├── up_down_counter.srcs/
│   ├── sources_1/new/
│   │   ├── modulo_up_down_counter.v
│   │   └── up_down_counter.v
│   └── sim_1/new/
│       ├── modulo_tb.v
│       └── tb.v
├── .gitignore
└── README.md
```

## Module Details

### `up_down_counter`
- **Inputs:** `clk`, `reset` (synchronous active-high), `dir`
- **Output:** `count [3:0]` (`reg`)
- **Behavior:**
  - `reset = 1`: resets `count` to `4'd0`.
  - `dir = 0`: decrements `count` by 1 (wraps `0` → `15`).
  - `dir = 1` (`default`): increments `count` by 1 (wraps `15` → `0`).

> **Code Note:** `up_down_counter.v` uses blocking assignments (`=`) inside a clocked `always @(posedge clk)` block. While it simulates as expected in this standalone module, non-blocking assignments (`<=`) are recommended for sequential logic (as already used in `modulo_up_down_counter.v`).

### `modulo_up_down_counter` (Top Module)
- **Parameters:** `low = 4'd5`, `high = 4'd12`
- **Inputs:** `clk`, `reset` (synchronous active-high), `dir`
- **Output:** `count [3:0]` (`reg`)
- **Behavior:**
  - `reset = 1`: loads `count <= low`.
  - `dir = 0`: counts down, wrapping from `low` back to `high`.
  - `dir = 1`: counts up, wrapping from `high` back to `low`.

## Simulation

- **Clock period (both testbenches):** `10 ns` (`always #5 CLK = ~CLK;`)
- **`modulo_tb` (default sim top):** overrides parameters to `low = 3`, `high = 10`; resets for `10 ns`, counts down for `80 ns` (8 cycles), then counts up for `80 ns` (8 cycles).
- **`tb`:** resets for `10 ns`, counts down for `60 ns` (6 cycles), then counts up for `60 ns` (6 cycles).

## Tool & Target Info

- **EDA Tool:** AMD Xilinx Vivado v2025.2 (64-bit)
- **Target Part:** `xc7a12ticsg325-1L`
- **Timescale:** `1ns / 1ps`

## How to Run

1. Open `up_down_counter.xpr` in Vivado.
2. Select either `modulo_tb` or `tb` as the simulation top in **Simulation Sources**.
3. Click **Run Simulation → Run Behavioral Simulation**.
