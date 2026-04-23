# Lab 4: Microprocessor Memory Caching 2

This project adds a **single-line instruction cache** to the CME 341 teaching microprocessor and compares cached execution against a slowed program-memory path.

The implementation focuses on:

- cache line reload control
- processor suspension during cache refill
- reset handling for cache initialization
- comparing a slow-memory baseline against a cached version

## Project Variants

- `micro_og/` - original microprocessor baseline
- `suspend_micro/` - suspension-capable version from the previous lab
- `single_cache/` - single-line cache implementation
- `rom_more_clk/` - slower program-memory experiment without cache
- `rom_more_clk_cache/` - slow-memory experiment with cache added back in
- `cache/` - cache module development and simulation assets

## Supporting Files

- `reference/` - reference source files used while building the cache-enabled design
- `computational_test_Lab34.hex` - program image used during evaluation
