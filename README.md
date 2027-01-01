# Verilog Digital Design Fundamentals (Vivado)

A curated collection of foundational combinational and sequential RTL designs written in **Verilog HDL** and verified in **AMD Xilinx Vivado v2025.2**, covering **gate-level**, **behavioral**, and **structural** modeling styles.

> Larger, system-level FPGA projects (**16-QAM Audio Transceiver**, **Traffic Light FSM Controller**, and **FIFO-Buffered Pipelined Multiplier**) are maintained as standalone repositories on my profile.

## Projects Included

| Project | Description | Modeling Style(s) | Testbench(es) |
| --- | --- | --- | --- |
| [`alu/`](alu/README.md) | 4-bit combinational ALU with 8 operations (including 4×4 multiply) and `s`, `z`, `ov`, `cy` flags | **Behavioral** | `alu.srcs/sim_1/new/tb.v` |
| [`up_down_and_modulo_counter/`](up_down_and_modulo_counter/README.md) | Synchronous 4-bit up/down counter and parameterized modulo up/down counter (`low`, `high`) | **Behavioral** | `tb.v`, `modulo_tb.v` |
| [`ripple_counter/`](ripple_counter/README.md) | 4-bit asynchronous ripple up-counter built from a 6-NAND edge-triggered D flip-flop | **Structural + Gate-level** | `ripple_counter.srcs/sim_1/new/tb.v` |
| [`ripple_carry_adder/`](ripple_carry_adder/README.md) | 4-bit ripple carry adder cascaded from gate-level full adders | **Structural + Gate-level** | `ripple_carry_adder.srcs/sim_1/new/tb.v` |
| [`shift_registers/`](shift_registers/README.md) | Complete set of 4-bit shift registers: SISO, SIPO, PISO, and PIPO | **Behavioral** | `siso_tb.v`, `sipo_tb.v`, `piso_tb.v`, `pipo_tb.v` |
| [`flash_adc/`](flash_adc/) | 4-bit flash ADC with clock-divided sampler (12,500 cycles/sample), 16-level uniform quantizer, and one-hot encoder | **Structural + Behavioral** | `flash_adc.srcs/sim_1/new/adc_tb.v` |

*Note: Switch-level modeling is not used in this repository.*

## Repository Layout

```text
verilog-digital-design/
├── alu/
├── up_down_and_modulo_counter/
├── ripple_counter/
├── ripple_carry_adder/
├── shift_registers/
├── flash_adc/
├── .gitignore
└── README.md
```

Each folder contains its Vivado `.xpr` project, RTL sources (`*.srcs/sources_1/new/`), simulation testbenches (`*.srcs/sim_1/new/`), and a dedicated `README.md` with port tables, truth/operation tables, and modeling details.

## Tool & Target Info

- **EDA Tool:** AMD Xilinx Vivado v2025.2 (64-bit)
- **Target Part:** `xc7a12ticsg325-1L`
- **Timescale:** `1ns / 1ps`

## How to Run

1. Open the desired subfolder's `.xpr` file in Vivado.
2. In the **Flow Navigator**, click **Run Simulation → Run Behavioral Simulation**.
3. Alternatively, compile the Verilog files directly with any simulator (e.g., Icarus Verilog / `iverilog`).
