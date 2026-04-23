# Lab 3: Microprocessor Pipeline and Memory Caching 1

This project extends a teaching microprocessor originally built in CME 341. The work focuses on:

- introducing artificial ROM delay to create a timing bottleneck
- adding one-stage and two-stage pipelining
- suspending the microprocessor while memory-related work completes

## Project Variants

- `micro_original/` - baseline microprocessor carried forward from the earlier course
- `microprocessor_slow_rom/` - slow-ROM version used to expose the critical path
- `microprocessor_srom_pipe1/` - first pipelined variant
- `microprocessor_srom_pipe2/` - deeper pipelined variant
- `suspend_micro/` - suspension logic used as the basis for later cache labs

## Supporting Files

- `pipe_test.hex` - program image used for the pipelining portion
- `computational_test_Lab34.hex` - program image reused in the cache sequence
- `microprocessor_tb.v` - top-level simulation support
