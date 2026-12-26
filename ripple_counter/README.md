# 4-Bit Asynchronous Ripple Counter

A 4-bit asynchronous (ripple) up-counter implemented in Verilog HDL from a gate-level edge-triggered D flip-flop in Vivado v2025.2.

## Modeling Style

| Module | File | Modeling Style | Details |
| --- | --- | --- | --- |
| `rcu` (top) | `ripple_counter.srcs/sources_1/new/rcu.v` | **Structural** | Instantiates four `dff` modules (`d1`–`d4`), feeding each flip-flop's `q_bar` back to its own `d` input (divide-by-2 toggle) and to the next stage's `clk` input. |
| `dff` | `ripple_counter.srcs/sources_1/new/dff.v` | **Gate-level** | Classic 6-NAND positive-edge-triggered D flip-flop with asynchronous active-low preset (`pr`) and reset (`rst`), built purely from `nand` (×6) and `buf` (×2) primitives. |
| `test_bench` | `ripple_counter.srcs/sim_1/new/tb.v` | **Behavioral** (Testbench) | Generates a 10 ns clock and verifies asynchronous reset, free-running counting, and asynchronous preset. |

*Note: Dataflow and switch-level modeling are not used in this project.*

## Project Structure

```text
ripple_counter/
├── ripple_counter.xpr
├── test_bench_behav.wcfg
├── ripple_counter.srcs/
│   ├── sources_1/new/
│   │   ├── dff.v
│   │   └── rcu.v
│   └── sim_1/new/
│       └── tb.v
├── .gitignore
└── README.md
```

## Module Details

### `dff`
- **Inputs:** `d`, `clk`, `rst` (active-low reset), `pr` (active-low preset)
- **Outputs:** `q`, `q_bar`
- **Implementation:** Six 3-input `nand` gates (`n1`–`n6`) plus two `buf` primitives driving `q` and `q_bar`.

### `rcu` (Top Module)
- **Inputs:** `clk`, `rst` (active-low), `pr` (active-low)
- **Outputs:** `q [3:0]`, `q_bar [3:0]`
- **Operation:**
  - Each flip-flop toggles on the rising edge of its clock (`d = q_bar`).
  - Because `d2`–`d4` are clocked by the previous stage's `q_bar` (falling edge of `q`), the outputs increment asynchronously as a 4-bit binary up-counter (`0000` → `0001` → ... → `1111` → `0000`).
  - `rst = 0` asynchronously clears `q` to `4'b0000`.
  - `pr = 0` asynchronously sets `q` to `4'b1111`.

## Simulation

- **Testbench:** `test_bench` (`ripple_counter.srcs/sim_1/new/tb.v`)
- **Waveform config:** `test_bench_behav.wcfg` (included in repository)
- **Clock period:** `10 ns` (`#5 CLK = ~CLK;`)
- **Sequence:**
  1. `RST = 0, PR = 1` for `10 ns` (asynchronous clear to `0000`).
  2. `RST = 1, PR = 1` for `160 ns` (16 clock cycles — full modulo-16 count).
  3. `PR = 0` for `10 ns` (asynchronous preset to `1111`).
  4. `PR = 1` for `50 ns` (continues counting from `1111`).

## Tool & Target Info

- **EDA Tool:** AMD Xilinx Vivado v2025.2 (64-bit)
- **Target Part:** `xc7a12ticsg325-1L`
- **Timescale:** `1ns / 1ps`

## How to Run

1. Open `ripple_counter.xpr` in Vivado.
2. Click **Run Simulation → Run Behavioral Simulation**.
3. Open `test_bench_behav.wcfg` if not loaded automatically to view the saved waveform layout.
