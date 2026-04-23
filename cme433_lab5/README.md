# Lab 5: Microprocessor Memory Caching 3

This project builds on the single-line cache from Lab 4 and explores two richer cache organizations for program memory:

- a 4-line direct-mapped cache
- a 2-way set-associative cache

The focus is on cache hit/miss behavior, line selection, tag tracking, and the architectural trade-offs between the different designs.

## Project Variants

- `single_cache/` - carried-forward single-line cache baseline
- `multi_cache/` - multi-line direct-mapped cache implementation
- `set_assoc_cache/` - 2-way set-associative cache implementation
- `provided/` - provided cache modules and program files used during the lab

## Key Files

- `multi_cache/microprocessor.v`
- `multi_cache/cache_multi.v`
- `set_assoc_cache/microprocessor.v`
- `set_assoc_cache/cache_set_assoc.v`
- `provided/cache_multi.v`
- `provided/cache_set_assoc.v`
