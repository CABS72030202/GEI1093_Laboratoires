# Lab 2 - Cortex-A53 reference code (ZUBoard 1CG)

Vitis standalone application that runs the three lab algorithms on the
application processor (Cortex-A53) and measures their execution time.
The step-by-step procedure is in the lab handout (section "Mise en oeuvre
sur le Cortex-A53 avec Vitis").

## Files

| File | Role |
|---|---|
| `src/timing_a53.h/.c` | Timing: generic timer `CNTPCT_EL0` and PMU cycle counter `PMCCNTR_EL0`, interrupt masking, overhead correction, statistics |
| `src/algos.h/.c` | Fibonacci (loop, series, recursive bonus); Q16.16 Newton-Raphson division (plus UDIV and FDIV references); 16x16 matrix-vector product (row, column, NEON) |
| `src/mv_data.h` | Matrix data. **Replace** with the data of the lab .mat file (`tools/export_mv_header.m`) |
| `src/main.c` | Functional checks, then measurement campaigns (warm, cold and disabled caches) |
| `tools/export_mv_header.m` | Generates `mv_data.h` from MATLAB |
| `tools/export_nr_rom.m` | Generates the Newton-Raphson seed ROM, identical to the C code (bit-for-bit check against the FPGA) |
| `tools/make_zuboard_xsa.tcl` | Instructor: builds the generic PS-only `.xsa` given to the students |
| `tools/init_zuboard.tcl` | Optional: starts the PS and programs the PL without Vitis (XSCT) |

All source files are plain ASCII, so Vitis displays them correctly.
Console messages printed by the program are in French (no accents).

## Off-board test (optional)

The algorithms can be checked on a PC with an AArch64 cross-compiler and
qemu. The times printed under qemu are meaningless.

```sh
aarch64-linux-gnu-gcc -O2 -mcpu=cortex-a53 -DHOST_TEST -static src/*.c -o lab2_host
qemu-aarch64 -cpu cortex-a53 ./lab2_host
```
