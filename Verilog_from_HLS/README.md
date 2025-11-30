# CRC Generator in Verilog (8-Cycle Architecture)

## Overview
This project implements a Cyclic Redundancy Check (CRC) checksum generator in Verilog using a sequential bit-wise polynomial division algorithm. The design processes one data bit per clock cycle and produces a 4-bit CRC checksum after 8 iterations.

## Specifications

| Parameter        |                      Value               |
|---------------------|----------------------|
| Data Width                   |                      8 bits              |
| CRC Width                      |                     4 bits               |
| Polynomial                  | `10110` (x⁴ + x² + x¹) |
| Processing Cycles  |                         8         |
| Architecture      | Sequential (XOR + Shift) |

Polynomial:
g(x) = x⁴ + x² + x¹
Binary: 10110

## Design Details
- A 12-bit shift register stores `{data, 4 zeros}`.
- On each clock:
  - If MSB (`array[11]`) is `1`, XOR upper 5 bits with polynomial.
  - Shift left by one bit.
- After 8 cycles, the upper 4 bits of the shift register are assigned as the CRC checksum.

### Expected Example Output
For:
Data = 10011010
Polynomial = 10110

Correct checksum:
CRC = 0010
Codeword = 10011010 0010


## Files Included
| File | Description |
|------|-------------|
| `crc.v` | CRC RTL implementation |
| `crc_tb.v` | Testbench for simulation |
| `README.md` | Project documentation |

## Simulation
This design is fully synthesizable and tested using:
- EDA Playground
- ModelSim
- Vivado Simulator

The testbench prints checksum and codeword once computation completes.

## Applications
- Data transmission integrity checking
- Embedded communication protocols
- Error detection hardware engines

## Conclusion
A hardware-efficient CRC checksum generator is successfully designed using polynomial long-division. The 8-cycle sequential method produces correct CRC with reduced resource cost.


