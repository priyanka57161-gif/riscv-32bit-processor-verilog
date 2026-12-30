# 32-bit RISC-V Processor Design using Verilog HDL

## Project Overview
This project implements a 32-bit RISC-V processor using Verilog HDL. It demonstrates the design and integration of essential processor components using a single-cycle architecture.

## Architecture
The processor consists of the following modules:
- ALU
- Register File
- Control Unit
- Immediate Generator
- Program Counter
- Instruction Memory
- Data Memory
- CPU Top Module

## Supported Instructions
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
├── .github/workflows/riscv-ci.yml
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
