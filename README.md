# 8-Bit Arithmetic Logic Unit (ALU) on DE10-Lite FPGA

This repository contains the Verilog HDL design, simulation testbenches, and hardware implementation files for an 8-bit Arithmetic Logic Unit (ALU) deployed on the Terasic DE10-Lite FPGA board.

## Project Overview
The design is developed and verified across two progressive stages:

1. **Stage 1 – 8-Bit Adder/Subtractor:** Implements two's complement addition and subtraction driven by onboard switches and pushbuttons, displaying outputs on the seven-segment hex displays (`HEX`).
2. **Stage 2 – 4-Operation ALU & Status Flags:** Expands the datapath to support **Addition**, **Subtraction**, **Bitwise AND**, and **Bitwise OR**, while generating **Negative (`N`)**, **Zero (`Z`)**, **Overflow (`V`)**, and **Carry (`C`)** status flags displayed on the onboard LEDs (`LEDR`).

## Verification
Functionality is validated in two phases:
- **RTL Simulation:** Verified against a structured testbench covering standard operations, edge cases, and signed/unsigned boundary conditions.
- **Hardware Testing:** Synthesized and tested on the DE10-Lite board using physical switch/button inputs, seven-segment readouts, and flag LEDs.
