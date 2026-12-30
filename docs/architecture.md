# RISC-V Processor Architecture

## 1. Overview

The 32-bit RISC-V processor is designed using Verilog HDL and follows a single-cycle architecture.

The processor integrates individual RTL modules to perform instruction fetching, decoding, execution, memory access, and register write-back.

## 2. Processor Architecture

```mermaid
flowchart TD
    A[Program Counter] --> B[Instruction Memory]
    B --> C[Instruction Decoder]
    C --> D[Control Unit]
    C --> E[Register File]
    C --> F[Immediate Generator]
    E --> G[ALU]
    F --> G
    D --> G
    G --> H[Data Memory]
    E --> H
    G --> I[Write Back]
    H --> I
    I --> E
    G --> J[Next PC Selection]
    J --> A
