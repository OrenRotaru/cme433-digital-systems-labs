
# Lab 1: FPGA Design Basics

This project explores LUT-based FPGA logic and the effect of HDL coding style on implementation. The design compares two parity generators built from the same 7-bit input:

- a conventional parity implementation
- a Davio-expansion-based implementation

## Design Files

- `rtl/parity_conventional.v` - conventional parity logic
- `rtl/parity_davio.v` - parity logic written using Davio expansion
- `rtl/parity_top.v` - top-level wrapper instantiating both versions
- `sim/parity_tb.v` - simulation testbench
- `Makefile` - local build, simulation, lint, and utilization targets

## Build and Simulation

```bash
make build
make sim
make view
make lint
make usage
make clean
```
