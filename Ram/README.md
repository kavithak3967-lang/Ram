# 8-Bit RAM Design Using Verilog

## 📌 Project Overview

This project implements a simple **8-bit Random Access Memory (RAM)** using Verilog HDL.

The RAM consists of **16 memory locations**, with each location capable of storing an 8-bit data value.

The design supports:

- Write operation
- Read operation
- 4-bit address selection
- 8-bit data input
- 8-bit data output
- Write enable control

This project also includes a Verilog testbench for functional verification and simulation.

---

## 🎯 Objectives

The main objectives of this project are:

1. To design an 8-bit RAM using Verilog HDL.
2. To understand how memory locations are addressed.
3. To implement read and write operations.
4. To create a testbench for RAM verification.
5. To simulate the RAM design.
6. To observe and analyze the simulation waveform.

---

## ⚙️ RAM Specifications

| Parameter | Value |
|-----------|-------|
| Data Width | 8 bits |
| Number of Locations | 16 |
| Address Width | 4 bits |
| Total Memory | 128 bits |
| Read Operation | Supported |
| Write Operation | Supported |
| Clock | Positive Edge |

### Memory Organization

The RAM contains:

```text
16 locations × 8 bits