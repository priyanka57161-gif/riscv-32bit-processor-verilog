# RISC-V Processor Functional Verification Report

## 1. Overview

This document describes the functional verification of the 32-bit RISC-V processor implemented using Verilog HDL.

The processor is verified through a dedicated Verilog testbench using Icarus Verilog simulation.

## 2. Verification Environment

- HDL: Verilog
- Simulation Tool: Icarus Verilog
- Testbench: tb_riscv_cpu.v
- Design Under Test: riscv_cpu
- Clock Period: 10 ns
- Reset: Synchronous reset
- Waveform: VCD format

## 3. Test Scenarios

The testbench executes a sample instruction sequence and checks the resulting register and memory values.

| Test | Expected Result |
|---|---|
| ADDI x1, x0, 5 | x1 = 5 |
| ADDI x2, x0, 10 | x2 = 10 |
| ADD x3, x1, x2 | x3 = 15 |
| SUB x4, x1, x2 | Intermediate result = -5 |
| AND x5, x1, x2 | x5 = 0 |
| OR x6, x1, x2 | x6 = 15 |
| SW x3, 0(x0) | Memory[0] = 15 |
| LW x4, 0(x0) | x4 = 15 |

## 4. Register Verification

The testbench checks the following register values:

| Register | Expected Value |
|---|---:|
| x1 | 5 |
| x2 | 10 |
| x3 | 15 |
| x4 | 15 |
| x5 | 0 |
| x6 | 15 |

## 5. Memory Verification

The testbench verifies that the store instruction writes the expected value into data memory.

- Memory address: 0
- Expected stored value: 15
- Verification: Direct memory value comparison

## 6. Simulation Features

- Clock generation with a 10 ns period.
- Reset initialization.
- Execution of eight sample instructions.
- Register value assertions.
- Data memory verification.
- VCD waveform generation.
- Simulation failure detection using `$fatal`.

## 7. Verification Result

The testbench reports:

`ALL CPU TESTS PASSED!`

when all register and memory checks succeed.

## 8. Conclusion

The testbench provides functional checks for arithmetic, logical, load, and store operations in the implemented RISC-V instruction subset.

Verification is limited to the test scenarios included in the current testbench. It does not establish complete RV32I compliance or exhaustive processor verification.
