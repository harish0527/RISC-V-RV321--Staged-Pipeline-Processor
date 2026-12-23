# 5-Stage Pipelined RISC-V RV32I Processor

## Overview

This project presents the design and implementation of a **32-bit, 5-stage pipelined RISC-V processor** based on the RV32I instruction set architecture using Verilog HDL.

The processor implements a pipelined datapath with dedicated instruction fetch, decode, execution, memory access, and writeback stages. Additional hazard-handling mechanisms are incorporated to ensure correct instruction execution in the presence of data and control dependencies.

## Architecture

The processor consists of five pipeline stages:

| Stage | Description |
|---|---|
| IF – Instruction Fetch | Fetches instructions and updates the program counter. |
| ID – Instruction Decode | Decodes instructions and reads register operands. |
| EX – Execute | Performs ALU operations and calculates branch targets. |
| MEM – Memory Access | Handles data memory read and write operations. |
| WB – Write Back | Writes execution or memory results back to the register file. |

## Key Features

- 32-bit RISC-V RV32I architecture.
- Five-stage pipelined datapath.
- 32 general-purpose registers (x0–x31).
- Dedicated ALU and instruction decoder.
- Arithmetic and logical operations.
- Load and store operations (byte, halfword, and word).
- Conditional branching and jump instructions.
- Data forwarding (EX-MEM and MEM-WB).
- Hazard detection and load-use hazard handling.
- Pipeline stalls and flush mechanisms.
- WB-to-ID register bypassing.
- JAL and JALR support.

## Hazard Handling

The processor incorporates mechanisms to handle pipeline dependencies:

- **Data Forwarding:** Resolves data dependencies by forwarding results from later pipeline stages.
- **Hazard Detection:** Detects load-use dependencies and generates appropriate stall signals.
- **Pipeline Flushing:** Prevents incorrect execution of instructions following taken branches and jumps.

## Verification

The processor was verified using Verilog testbenches and functional simulation.

The verification covered:

- Arithmetic and logical instruction execution.
- Load and store operations.
- Signed and unsigned memory accesses.
- Conditional branch instructions.
- JAL and JALR operations.
- Data forwarding scenarios.
- Load-use hazard detection.
- Pipeline stalls and flushes.
- Integrated processor regression testing.

## Tools and Technologies

- **HDL:** Verilog
- **Simulation and FPGA Tools:** Xilinx Vivado
- **Synthesis:** Cadence Genus
- **Physical Design:** Cadence Innovus
- **Target FPGA:** Xilinx Artix-7 (XC7A35T)

## Project Objective

The primary objective of this project is to understand and implement processor microarchitecture concepts, including instruction pipelining, datapath design, control logic, and pipeline hazard management.

The project provides practical experience in RTL design, functional verification, and digital processor implementation.

## Author

Designed and implemented as a personal VLSI and digital design project.

**Project:** 5-Stage Pipelined RISC-V RV32I Processor  
**Language:** Verilog HDL

<img width="1537" height="697" alt="image" src="https://github.com/user-attachments/assets/9658cb2b-d109-4a6f-b466-8a618855dc39" />

OUTPUT
<img width="1517" height="725" alt="image" src="https://github.com/user-attachments/assets/0c8dc44c-894f-4bf3-82f1-dcddc09bb50b" />


