# Low-Power INT8 Edge AI Compute Core

Designed and simulated digital logic and an **INT8 Low-Power Multiply-Accumulate (MAC) Edge AI Compute Core** from scratch in **Verilog** using **Icarus Verilog** (iverilog / vvp) and waveform inspection.

## Stages (01 to 13)
- 01_logic_gates to 05_mux_2to1: Logic gates, half/full adder, ripple carry adder, 2:1 MUX
- 06_d_flip_flop to 09_mult_4bit: D flip-flop, 4-bit register, 4-bit ALU, 4-bit multiplier
- 10_mac_unit to 13_edge_ai_core: Mini MAC, signed INT8 MAC, low-power enable gating, and top-level edge_ai_core with valid status and self-checking testbench

## Run Simulation
```powershell
cd 13_edge_ai_core; iverilog -o sim.out edge_ai_core.v edge_ai_core_tb.v; vvp sim.out
```

## Authorship & Usage Notice
Copyright (c) 2026 Mohamed Amaan Marikkar. All Rights Reserved.

This repository is published strictly for portfolio presentation and educational viewing. Copying, redistributing, claiming authorship, or using any part of this RTL design or verification code for commercial purposes without explicit written permission from the author is prohibited.

## Commercial-Grade IP Upgrade (Stages 14–16)
- **Stage 14 (`14_mac_array_1x4`):** 4-lane parallel signed INT8 MAC vector unit (`4X` throughput per active cycle) with 18-bit overflow-safe adder tree and low-power input operand gating (`en = 0`).
- **Stage 15 (`15_mac_bus_wrapper`):** 32-bit memory-mapped register bus wrapper (`CTRL`, `VEC_A`, `VEC_B`, `ACC_OUT`, `STATUS`) for SoC/FPGA processor integration.
- **Stage 16 (`16_mac_ip_top`):** Parameterized top-level commercial IP wrapper (`DATA_W`, `ACC_W`) with self-checking verification.
- **IP Documentation:** See [`IP_DATASHEET.md`](./IP_DATASHEET.md) for architecture specifications, register map, and licensing terms under FOJIX Digital Solutions.
