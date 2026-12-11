# FOJIX Low-Power INT8 Edge AI MAC IP Core - Datasheet

- **IP Name:** `mac_ip_top` (backed by `mac_bus_wrapper` and `mac_array_1x4`)
- **Author & IP Owner:** Mohamed Amaan (Founder & CEO, FOJIX Digital Solutions)
- **Language:** Verilog RTL (Simulation-verified with Icarus Verilog)
- **Compute Throughput:** 4x Signed INT8 Multiply-Accumulate operations per active clock cycle (4-lane parallel dot-product)
- **Accumulator Width:** 32-bit signed accumulator with 18-bit overflow-safe adder tree
- **Power Management:** Input operand gating (`en = 0` zeros active vector lanes to curb switching activity) plus synchronous reset/clear (`rst`, `clr`)

## Register Map (32-Bit Memory-Mapped Interface)
| Offset | Register | Access | Description |
| :--- | :--- | :--- | :--- |
| `0x00` | `CTRL` | Write | Bit `0`: single-cycle `start`/`en` pulse; Bit `1`: single-cycle `clr` accumulator pulse |
| `0x04` | `VEC_A` | Read/Write | Packed `{a3, a2, a1, a0}` (four 8-bit signed inputs) |
| `0x08` | `VEC_B` | Read/Write | Packed `{b3, b2, b1, b0}` (four 8-bit signed weights/inputs) |
| `0x0C` | `ACC_OUT` | Read-Only | 32-bit signed accumulated output |
| `0x10` | `STATUS` | Read-Only | Bit `0`: `done` / `valid` status flag |

## Commercial Licensing & Delivery Terms
- **Current Status:** Educational / Non-Commercial Viewing on public GitHub (`All Rights Reserved - Educational Viewing Only, No Commercial Use or Redistribution Without Permission`).
- **Evaluation Tier:** Pre-compiled simulation testbench / evaluation package for technical review under NDA.
- **Commercial License Tier:** Custom licensing via FOJIX Digital Solutions for FPGA/ASIC integration, bus protocol adaptation (e.g., AXI4-Lite / APB), or netlist/RTL delivery under signed agreement.