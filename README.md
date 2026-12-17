# Asynchronous FIFO Design Using Verilog HDL

A dual-clock Asynchronous FIFO design implemented in Verilog HDL using Gray code pointers and clock domain synchronization.

## Project Overview

This project implements an Asynchronous FIFO with a depth of 16 words and a data width of 8 bits. It transfers data between independent write and read clock domains.

The design includes binary and Gray code pointers, two-stage synchronizers, FIFO memory, and Full/Empty flag generation.

## Design Specifications

| Parameter | Value |
|---|---|
| FIFO Depth | 16 |
| Data Width | 8 bits |
| Total Storage | 128 bits |
| Write Clock | 100 MHz |
| Read Clock | 50 MHz |
| HDL | Verilog |
| Simulation Tool | Xilinx Vivado |

## Block Diagram

![Asynchronous FIFO Block Diagram](async_fifo_block_diagram.png)

## Architecture and Features

- Independent write and read clock domains
- Binary pointers for memory addressing
- Gray code pointers for Clock Domain Crossing (CDC)
- Two-flop synchronizers for pointer transfer
- Full and Empty flag generation
- Separate FIFO read and write operations
- Protection against writing when Full and reading when Empty

## Project Structure

| File | Description |
|---|---|
| async_fifo_top.v | Top-level FIFO module |
| bin2gray.v | Binary-to-Gray converter |
| fifo_memory.v | FIFO memory storage |
| write_pointer.v | Write pointer and Full logic |
| read_pointer.v | Read pointer and Empty logic |
| synchronizer.v | Two-stage synchronizer |
| testbench/async_fifo_tb.v | Main FIFO testbench |

## Design Concepts

### Binary Pointer
Used for FIFO memory addressing and pointer increment during valid read and write operations.

### Gray Code Pointer
Gray code is used for pointer transfer between clock domains. Only one bit changes between consecutive Gray code values, reducing the risk of incoherent multi-bit sampling.

### Two-Flop Synchronizer
A two-stage synchronizer transfers Gray-coded pointer information into the destination clock domain and helps reduce metastability propagation.

### Full and Empty Detection
- Full: Detected by comparing the next write Gray pointer against the synchronized read Gray pointer with its two most significant bits inverted.
- Empty: Detected when the next read Gray pointer matches the synchronized write Gray pointer.

## Verification

The design was simulated in Xilinx Vivado using independent write and read clocks.

Test scenarios included:
- Reset operation
- FIFO write and read operations
- Data ordering verification
- Full and Empty flag assertion
- Write protection when Full
- Read protection when Empty
- Simultaneous read/write activity

The exercised data-checking tests passed in simulation.
### Data Transfer and Empty Flag

![Async FIFO Data Transfer](async_fifo_data_transfer_and_empty_flag.png)
### Complete Simulation Waveform

![Async FIFO Waveform](async_fifo_waveform.png)

## Learning Outcomes

- Asynchronous FIFO architecture
- Clock Domain Crossing (CDC)
- Gray code pointer implementation
- FIFO Full and Empty logic
- Modular RTL design in Verilog
- Testbench development and simulation

## Author

Harsh Pandey  
M.Tech – ECED[Communication Systems] 
MNNIT Allahabad
