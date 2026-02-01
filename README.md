# RISC-V Radix-4 Booth Multiplier

## Overview
This project implements a **Radix-4 Booth Multiplier** using **Verilog HDL** for
high-performance arithmetic operations in **RISC-V based processors**.
Radix-4 Booth encoding reduces the number of partial products, resulting in
faster multiplication compared to conventional methods.

---

## Motivation
In basic array multipliers, the number of partial products increases with
operand width, leading to higher delay and power consumption.
The **Radix-4 Booth algorithm** optimizes multiplication by:
- Encoding the multiplier bits
- Reducing partial products by approximately **50%**
- Improving speed and efficiency

---

## Booth Encoding Principle
Radix-4 Booth encoding examines **three bits at a time**:
- One current bit
- One previous bit
- One next bit

### Encoding Table
| Multiplier Bits | Operation |
|-----------------|-----------|
| 000, 111 | 0 |
| 001, 010 | +M |
| 011 | +2M |
| 100 | -2M |
| 101, 110 | -M |

Where **M** is the multiplicand.

---

## Architecture
- Booth Encoder
- Partial Product Generator
- Partial Product Accumulator
- Final Adder

The design efficiently integrates with RISC-V arithmetic units.

---

## Features
- Radix-4 Booth multiplication
- Reduced partial products
- Faster operation than conventional multipliers
- Modular Verilog design
- Suitable for RISC-V datapath integration

---

## Files Included
- `booth_multiplier.v` / `radix4_booth.v` – Radix-4 Booth multiplier module  
- `tb_booth.v` – Testbench for verification  
- Waveform screenshots (if included)  
- Vivado project files (`.xpr`, `.srcs`) – optional  

---

## Tools Used
- Verilog HDL  
- Xilinx Vivado  
- Git & GitHub  

---

## Simulation & Verification
- Testbench validates signed and unsigned multiplication
- Correct product verified for multiple test vectors
- Waveforms analyzed using Vivado simulator

---

## Performance Advantages
| Multiplier Type | Partial Products | Speed |
|----------------|------------------|-------|
| Conventional Multiplier | N | Slow |
| Radix-4 Booth Multiplier | N/2 | Fast |

---

## Applications
- RISC-V processors
- Arithmetic Logic Units (ALU)
- Digital Signal Processing (DSP)
- High-performance VLSI systems

---

## Author
**Aashi Awasthi**  

