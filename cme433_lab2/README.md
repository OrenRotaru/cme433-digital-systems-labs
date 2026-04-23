# Lab 2: Carry-Lookahead Adder

This project compares two 32-bit adder architectures:

- a ripple-carry adder
- a carry-lookahead adder (CLA)

The implementation includes hierarchical CLA building blocks, clocked top-level wrappers, and verification for arithmetic correctness and CLA propagate/generate behavior.

## Project Layout

- `cme433_lab2/rtl/` - adder implementations and top-level modules
- `cme433_lab2/verification/` - SystemVerilog testbenches
- `cme433_lab2/script/` - simulation helper scripts
- `cme433_lab2/doc/testbench_output.txt` - saved verification output

## Key Files

- `cme433_lab2/rtl/ripple_carry_adder.v`
- `cme433_lab2/rtl/CLA_adder_32bit.v`
- `cme433_lab2/rtl/CLA_unit_4.v`
- `cme433_lab2/rtl/CLA_unit_8.v`
- `cme433_lab2/verification/top_tb.sv`
