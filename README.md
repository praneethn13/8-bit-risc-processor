# 8-bit RISC Processor

A simple 8-bit RISC processor designed and simulated using **Verilog HDL** and **AMD Xilinx Vivado**.

## 📌 Project Overview

This project implements a basic 8-bit RISC processor datapath consisting of a program counter, instruction memory, control unit, register file, and ALU.

The processor supports basic arithmetic and logical operations and was verified using Verilog testbenches in Vivado simulation.

## 🏗️ Architecture

The processor consists of the following major modules:

- **Program Counter (PC)** – Maintains the address of the current instruction.
- **Instruction Memory** – Stores and provides 8-bit instructions.
- **Control Unit** – Decodes the instruction opcode and generates control signals.
- **Register File** – Contains four 8-bit registers with two read ports and one write port.
- **ALU** – Performs arithmetic and logical operations.
- **CPU Datapath** – Connects the processor components together.
- **CPU Top Module** – Integrates the complete processor.

## ⚙️ Instruction Format

The processor uses an 8-bit instruction format:

| Bits | Field |
|------|-------|
| 7:6  | Opcode |
| 5:4  | Source Register 1 |
| 3:2  | Source Register 2 |
| 1:0  | Destination Register |

## 🧮 Supported Operations

| Opcode | Operation | ALU Function |
|--------|-----------|--------------|
| `00` | ADD | A + B |
| `01` | SUB | A - B |
| `10` | AND | A & B |
| `11` | OR | A \| B |

## 🧩 Technologies Used

- Verilog HDL
- AMD Xilinx Vivado
- RTL Design
- Digital Logic Design
- Processor Datapath Design
- Verilog Simulation

## 📁 Project Structure

```text
8-bit-risc-processor/
│
├── 8bit risc processor.srcs/
│   ├── sources_1/
│   │   └── new/
│   │       ├── alu.v
│   │       ├── control_unit.v
│   │       ├── cpu.v
│   │       ├── cpu_datapath.v
│   │       ├── instruction_memory.v
│   │       ├── program_counter.v
│   │       └── register_file.v
│   │
│   └── sim_1/
│       └── new/
│           ├── alu_tb.v
│           ├── control_unit_tb.v
│           ├── cpu_tb.v
│           ├── cpu_datapath_tb.v
│           ├── instruction_memory_tb.v
│           ├── program_counter_tb.v
│           └── register_file_tb.v
│
└── 8bit risc processor.xpr
## 🧪 Verification

The processor was tested using Verilog testbenches in **AMD Xilinx Vivado Simulator**.

The testbenches verify:

- ALU operations
- Register file read/write operations
- Program counter operation
- Instruction memory
- Control unit
- Complete CPU datapath

## 🚀 Future Improvements

- Add load/store instructions
- Add branch and jump instructions
- Expand the register file
- Add data memory
- Implement a larger instruction set
- Implement the processor on an FPGA board

## 👨‍💻 Author

**Praneeth N**

Electronics and Communication Engineering

---

⭐ This project demonstrates the design and simulation of a basic 8-bit RISC processor using Verilog HDL and AMD Xilinx Vivado.
