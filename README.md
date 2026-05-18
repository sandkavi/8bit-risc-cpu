# 8-bit Single-Cycle RISC CPU

A fully functional 8-bit single-cycle RISC CPU implemented 
in Verilog with a custom ISA, verified through simulation.

## Architecture Overview

- 8-bit datapath
- 4 general purpose registers (R0-R3)
- 16-bit fixed-width instruction format
- Single-cycle execution
- Custom 8-instruction ISA

## ISA Summary

| Instruction | Format | Operation |
|---|---|---|
| ADD rd, rs1, rs2 | R-type | rd = rs1 + rs2 |
| SUB rd, rs1, rs2 | R-type | rd = rs1 - rs2 |
| AND rd, rs1, rs2 | R-type | rd = rs1 & rs2 |
| OR  rd, rs1, rs2 | R-type | rd = rs1 | rs2 |
| ADDI rd, rs1, imm | I-type | rd = rs1 + imm |
| MOVI rd, imm | M-type | rd = imm |
| NOP | — | no operation |
| HALT | — | stop execution |

## Instruction Encoding

R-type: [15:13] opcode | [12:11] rd | [10:9] rs1 | [8:7] rs2 | [6:0] unused
I-type: [15:13] opcode | [12:11] rd | [10:9] rs1 | [8:0] imm
M-type: [15:13] opcode | [12:11] rd | [10:0] imm

## Module Hierarchy

cpu (top)
├── pc               — Program counter with halt and reset
├── instruction_memory — ROM with encoded test program
├── control_unit     — Instruction decoder and control signal generator
└── datapath
    ├── alu          — ADD, SUB, AND, OR with Zero/Cout/Overflow flags
    └── reg_file     — 4x8-bit register file

## Simulation Results

Test program executed:
MOVI R1, 5    → R1 = 5
MOVI R2, 3    → R2 = 3
ADD  R3,R1,R2 → R3 = 8
SUB  R0,R1,R2 → R0 = 2
AND  R3,R1,R2 → R3 = 1
OR   R0,R1,R2 → R0 = 7
ADDI R0,R1,5  → R0 = 10
HALT          → CPU halted at cycle 8

All instructions verified correct.

## Tools Used

- Icarus Verilog — simulation
- GTKWave — waveform viewing
- VS Code — development environment

## How to Run

Install Icarus Verilog, then:
```bash
iverilog -o cpu_TB.vvp src/*.v tb/cpu_TB.v && vvp cpu_TB.vvp
```

## Project Structure

CPU/
├── src/
│   ├── alu.v
│   ├── reg_file.v
│   ├── datapath.v
│   ├── pc.v
│   ├── instruction_memory.v
│   ├── control_unit.v
│   └── cpu.v
└── tb/
    ├── alu_TB.v
    ├── reg_file_TB.v (if exists)
    ├── datapath_TB.v
    ├── pc_TB.v
    ├── instruction_memory_TB.v
    ├── control_unit_TB.v
    └── cpu_TB.v
