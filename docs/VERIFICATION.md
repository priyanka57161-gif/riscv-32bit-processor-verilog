# RISC-V Processor Functional Verification Report

## 1. Overview

This document describes the functional verification of a 32-bit single-cycle RISC-V processor implemented using Verilog HDL.

The processor is verified using a dedicated Verilog testbench and Icarus Verilog simulation.

## 2. Verification Environment

- HDL: Verilog
- Simulation Tool: Icarus Verilog
- Testbench: tb_riscv_cpu.v
- Design Under Test: riscv_cpu
- Clock Period: 10 ns
- Reset: Synchronous reset
- Waveform: VCD format

## 3. Test Scenarios

The testbench executes a sample instruction sequence and checks register and memory values.

| Test | Expected Result |
|---|---|
| ADDI x1, x0, 5 | x1 = 5 |
| ADDI x2, x0, 10 | x2 = 10 |
| ADD x3, x1, x2 | x3 = 15 |
| SUB x4, x1, x2 | ALU result = -5 (observed in simulation) |
| AND x5, x1, x2 | x5 = 0 |
| OR x6, x1, x2 | x6 = 15 |
| SW x3, 0(x0) | Memory[0] = 15 |
| LW x4, 0(x0) | x4 = 15 |

## 4. Register Verification

The testbench checks the following final register values:

| Register | Expected Value |
|---|---:|
| x1 | 5 |
| x2 | 10 |
| x3 | 15 |
| x4 | 15 |
| x5 | 0 |
| x6 | 15 |
| x7 | 0 |
| x8 | 77 |

## 5. Memory Verification

The testbench verifies that the store instruction writes the expected value into data memory.

- Memory address: 0
- Expected stored value: 15
- Verification: Direct memory value comparison

## 6. BEQ Branch Verification

The instruction memory includes a BEQ test scenario.

- Branch instruction: BEQ x1, x1, +8
- Expected behavior: Branch taken because both register values are equal.
- Skipped instruction: ADDI x7, x0, 99
- Branch target: ADDI x8, x0, 77

The testbench checks:
- x7 remains 0, confirming the skipped instruction did not execute.
- x8 becomes 77, confirming execution at the branch target.

## 7. Simulation Features

- Clock generation with a 10 ns period.
- Reset initialization.
- Sample arithmetic and logical instruction execution.
- Load and store operations.
- BEQ branch verification.
- Register and data memory assertions.
- VCD waveform generation.
- Simulation failure detection using `$fatal`.

## 8. Verification Result

The simulation testbench is designed to report:

`ALL CPU TESTS PASSED!`

when all register, memory, and branch assertions succeed.

RISC-V Processor CI Run #19 completed successfully on GitHub Actions.

## 9. Conclusion

The testbench verifies selected arithmetic, logical, memory, and BEQ branch operations in the implemented RISC-V instruction subset.

Verification is limited to the test scenarios included in the current testbench. It does not establish complete RV32I compliance or exhaustive processor verification.
