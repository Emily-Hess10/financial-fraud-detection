# financial-fraud-detection
Final Project Part 2: Final Project MVP

# Financial Fraud Detection – C Performance Optimization

## Project Overview

This project compares two implementations of a financial fraud detection program written in C. The goal is to evaluate how memory organization and data structure selection affect program performance.

Both implementations generate synthetic financial transactions and identify transactions exceeding $5,000 as suspicious.

## Implementations

### Baseline Implementation

- Uses a linked list to store transactions.
- Allocates memory individually for each transaction.
- Traverses transactions using next pointers.
- Releases each transaction individually.
- Requires 32 bytes per transaction structure.

### Optimized Implementation

- Uses a contiguous array to store transactions.
- Allocates all transactions in one block of memory.
- Uses sequential memory access.
- Improves spatial locality and creates predictable memory access patterns.
- Releases all transactions with one free call.
- Requires 24 bytes per transaction structure.

## Project Files

| File | Description |
|---|---|
| baseline.c | Baseline linked-list implementation |
| optimized.c | Optimized array implementation |
| benchmark.ps1 | Automated performance benchmarking script |
| benchmark_results.csv | Median execution times and speedups |
| benchmark_raw_results.csv | Individual benchmark trials |
| compiler_benchmark.ps1 | Compiler optimization benchmarking script |
| compiler_results.csv | Compiler optimization median results |
| compiler_raw_results.csv | Individual compiler benchmark trials |
| baseline.s | Baseline x86-64 assembly |
| optimized.s | Optimized x86-64 assembly |
| .gitignore | Excludes unnecessary generated files |

## Requirements

- Windows
- GCC compiler
- MSYS2 UCRT64
- PowerShell

The programs use the Windows QueryPerformanceCounter() function for high-resolution timing.

## Compilation

Compile the baseline program:

`gcc -Wall -Wextra -O2 baseline.c -o baseline.exe`

Compile the optimized program:

`gcc -Wall -Wextra -O2 optimized.c -o optimized.exe`

## Usage

Run the baseline implementation:

`.\baseline.exe 1000000`

Run the optimized implementation:

`.\optimized.exe 1000000`

The command-line argument determines the number of transactions generated. If no argument is provided, the program generates 1,000 transactions.

Both programs validate input and handle memory allocation failures.

## Example Results

When processing 1,000,000 transactions, both programs identify 499,900 suspicious transactions.

## Performance Benchmarking

Both implementations were compiled using GCC 16.2.0 with the -O2 optimization setting. Each program was tested five times at each dataset size, and the median execution time was calculated.

| Transactions | Baseline (seconds) | Optimized (seconds) | Speedup |
|---:|---:|---:|---:|
| 10,000 | 0.001418600 | 0.000115400 | 12.29x |
| 50,000 | 0.004419000 | 0.000489700 | 9.02x |
| 100,000 | 0.008255000 | 0.001212900 | 6.81x |
| 1,000,000 | 0.083587000 | 0.013000000 | 6.43x |

The optimized implementation achieved an average speedup of approximately 8.64 times across the four dataset sizes.

Execution times include memory allocation, transaction generation, and fraud detection. Printing and memory cleanup are excluded.

## Running the Benchmarks

To allow scripts to run in the current PowerShell session:

`Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`

Run the performance benchmark:

`.\benchmark.ps1`

Run the compiler optimization benchmark:

`.\compiler_benchmark.ps1`

The scripts automatically compile the programs, run the benchmark trials, verify the suspicious transaction counts, calculate medians, and export results to CSV files.

The scripts assume GCC is installed in C:\msys64\ucrt64\bin. Adjust this path if necessary.

## Compiler Optimization Comparison

The optimized implementation was tested using three GCC optimization levels with 1,000,000 transactions.

| Optimization Level | Median Time (seconds) | Speedup vs. -O0 |
|---|---:|---:|
| -O0 | 0.015802500 | 1.00x |
| -O2 | 0.012472300 | 1.27x |
| -O3 | 0.014107300 | 1.12x |

The -O2 optimization level produced the fastest median execution time in these tests.

## Assembly Analysis

Generate assembly using Intel syntax:

`gcc -O2 -S -masm=intel baseline.c -o baseline.s`

`gcc -O2 -S -masm=intel optimized.c -o optimized.s`

The baseline implementation retrieves the next transaction through a memory-dependent pointer load. The optimized implementation calculates the next transaction address by adding 24 bytes, creating a predictable sequential memory access pattern.

## Testing Environment

- Processor: 12th Gen Intel Core i7-1255U
- Architecture: x86-64
- Physical cores: 10
- Logical processors: 12
- L2 cache: 6.5 MiB
- L3 cache: 12 MiB
- Physical RAM reported: 31.62 GiB
- Operating system: Windows
- Compiler: GCC 16.2.0

## Limitations and Future Improvements

This program uses synthetic transactions and a simplified threshold-based fraud detection rule. It is intended to demonstrate performance optimization rather than serve as a real-world fraud detection system.

Future improvements could include realistic transaction datasets, additional fraud detection rules, direct measurement of cache performance, and testing on different CPU architectures.

## Author

Emily Hess

Carlow University

Intro to C – Final Project