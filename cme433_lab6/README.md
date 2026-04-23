# Lab 6: GPU Architecture and OpenCL

This project introduces OpenCL programming through device discovery, vector addition, and CPU vs. GPU matrix multiplication.

## Key Files

- `clDeviceQuery.cpp` - queries available OpenCL platforms and devices
- `vectorAdd.c` - host-side OpenCL vector addition example
- `vectorAdd_kernel.cl` - vector addition kernel
- `matrixMul.c` - CPU matrix multiplication baseline
- `matrixmul_host.c` - host-side OpenCL matrix multiplication program
- `matrixmul_kernel.cl` - OpenCL kernel for matrix multiplication
- `verifyMatrixMul.py` - helper script for checking matrix multiplication results
- `Makefile` - local build targets

## Build Targets

```bash
make
make deviceQuery
make vectorAdd
make matrixMulCPU
make matrixMulGPU
```
