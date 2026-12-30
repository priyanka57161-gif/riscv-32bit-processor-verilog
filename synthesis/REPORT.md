# RISC-V Processor Synthesis Report

## 1. Overview

This report presents the synthesis statistics of the 32-bit RISC-V processor implemented using Verilog HDL.

The design was synthesized using Yosys Open SYnthesis Suite.

## 2. Synthesis Environment

- HDL: Verilog
- Synthesis Tool: Yosys
- Yosys Version: 0.52
- Top Module: riscv_cpu
- Architecture: 32-bit Single-Cycle RISC-V
- Automation: GitHub Actions

## 3. Overall Synthesis Statistics

| Parameter | Result |
|---|---:|
| Total Hierarchical Cells | 32,058 |
| Total Wire Bits | 33,509 |
| Public Wire Bits | 10,332 |
| Total Ports | 45 |
| Total Port Bits | 635 |
| Memory Bits After Mapping | 0 |
| Processes After Synthesis | 0 |

## 4. Top-Level CPU Statistics

| Cell Type | Count |
|---|---:|
| AND | 155 |
| MUX | 96 |
| NOT | 1 |
| OR | 52 |
| XOR | 92 |
| Total CPU Module Cells | 403 |

## 5. Register File Statistics

| Cell Type | Count |
|---|---:|
| AND | 89 |
| DFFE | 1,024 |
| MUX | 3,148 |
| NOT | 5 |
| OR | 44 |
| Total Cells | 4,310 |

## 6. Program Counter Statistics

| Cell Type | Count |
|---|---:|
| SDFFE | 32 |
| Total Cells | 32 |

## 7. Design Hierarchy

The synthesized processor contains the following modules:

- ALU
- Control Unit
- Data Memory
- Immediate Generator
- Instruction Memory
- Program Counter
- Register File
- RISC-V CPU Top Module

## 8. Synthesis Results

- All RTL modules were successfully parsed.
- Module hierarchy was successfully analyzed.
- Synthesis optimization completed.
- Netlist generation completed successfully.
- GitHub Actions synthesis workflow passed.

## 9. Conclusion

The 32-bit RISC-V processor RTL design was successfully synthesized using Yosys.

The generated synthesis statistics demonstrate successful RTL processing, hierarchy analysis, logic optimization, and netlist generation.

Note: Cell counts represent Yosys generic logic cells. They are not ASIC gate counts, FPGA resource utilization, or physical chip area measurements.

## 10. Implementation Scope

This project implements a selected subset of RV32I instructions using a single-cycle architecture.

FPGA deployment, physical hardware validation, and full RV32I instruction coverage are outside the current project scope.
