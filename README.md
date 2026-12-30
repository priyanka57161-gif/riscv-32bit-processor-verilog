
# 32-bit RISC-V Processor Design using Verilog HDL

## Project Overview

This project focuses on designing and implementing a 32-bit RISC-V processor using Verilog HDL.

The processor follows a single-cycle architecture and integrates essential CPU components to execute a selected subset of RV32I instructions.

## Project Objectives

- Design a 32-bit RISC-V processor.
- Implement essential processor datapath components.
- Develop instruction decoding and control logic.
- Integrate memory and register operations.
- Verify processor functionality through RTL simulation.

## Architecture

The processor consists of the following modules:

### 1. Arithmetic Logic Unit (ALU)
- Performs arithmetic operations.
- Supports logical and bitwise operations.
- Implements shift and comparison operations.

### 2. Register File
- Contains 32 general-purpose registers.
- Supports two read ports and one write port.
- Register x0 always returns zero.

### 3. Control Unit
- Decodes instruction opcodes.
- Generates control signals.
- Selects appropriate ALU operations.

### 4. Immediate Generator
- Extracts immediate values from instructions.
- Supports I-type, S-type, and B-type formats.
- Performs sign extension.

### 5. Program Counter
- Maintains the current instruction address.
- Updates the PC for sequential execution.

### 6. Instruction Memory
- Stores sample RISC-V instructions.
- Provides instructions based on the program counter.

### 7. Data Memory
- Supports load and store operations.
- Provides data read and write functionality.

### 8. RISC-V CPU
- Integrates all processor modules.
- Implements the single-cycle datapath.
- Coordinates instruction execution.

## Supported Instructions

The implemented instruction subset includes:

- Arithmetic: ADD, SUB, ADDI
- Logical: AND, OR, XOR
- Comparison: SLT
- Shift: SLL, SRL, SRA
- Memory: LW, SW
- Branch: BEQ-style zero comparison

## Technology Stack

- Verilog HDL
- Icarus Verilog
- GTKWave
- GitHub Actions
- Git and GitHub

## Repository Structure

```text
riscv-32bit-processor-verilog/
├── .github/
│   └── workflows/
│       └── riscv-ci.yml
├── rtl/
│   ├── alu.v
│   ├── register_file.v
│   ├── control_unit.v
│   ├── imm_gen.v
│   ├── program_counter.v
│   ├── instruction_memory.v
│   ├── data_memory.v
│   └── riscv_cpu.v
└── tb/
    └── tb_riscv_cpu.v
