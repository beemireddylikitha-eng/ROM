# 16x8 ROM Design in Verilog

## Overview

This project implements a **16 x 8-bit Read-Only Memory (ROM)** using Verilog HDL.

The ROM contains 16 memory locations, and each memory location stores an 8-bit value. A 4-bit address is used to select one of the 16 memory locations.

The project includes:

* Verilog ROM design
* Verilog testbench
* Simulation using Icarus Verilog
* Waveform generation using GTKWave
* Predefined ROM data
* GitHub-ready project structure

## ROM Specifications

| Parameter           |       Value |
| ------------------- | ----------: |
| Memory Type         |         ROM |
| Number of Locations |          16 |
| Data Width          |      8 bits |
| Address Width       |      4 bits |
| Total Capacity      |    128 bits |
| Read Operation      | Synchronous |
| HDL                 |     Verilog |

## Block Diagram

```text
             +----------------+
 Address --->|                |
   [3:0]     |      ROM       |----> Data [7:0]
             |     16 x 8     |
 Clock ----->|                |
             +----------------+
```

## Memory Contents

| Address | Data |
| ------: | ---: |
|       0 |   A5 |
|       1 |   3C |
|       2 |   7F |
|       3 |   12 |
|       4 |   89 |
|       5 |   45 |
|       6 |   D2 |
|       7 |   66 |
|       8 |   F0 |
|       9 |   1B |
|      10 |   C3 |
|      11 |   5A |
|      12 |   96 |
|      13 |   28 |
|      14 |   BD |
|      15 |   E1 |

## Working Principle

The ROM uses a 4-bit address input.

Since a 4-bit address can represent 16 different values:

```text
2^4 = 16
```

the ROM contains 16 memory locations.

Each location contains 8 bits:

```text
16 locations × 8 bits = 128 bits
```

The ROM output is updated on the rising edge of the clock.

For example, when:

```text
Address = 4'd3
```

the ROM returns:

```text
Data = 8'h12
```

Similarly:

```text
Address = 4'd10
Data    = 8'hC3
```

## Files

```text
ROM/
├── README.md
├── rtl/
│   └── rom.v
├── tb/
│   └── rom_tb.v
└── sim/
    └── .gitkeep
```

### `rtl/rom.v`

Contains the synthesizable ROM design.

### `tb/rom_tb.v`

Contains the testbench used to verify all 16 ROM addresses.

### `sim/`

Used to store simulation-related files such as waveform output.

## Simulation

This project can be simulated using **Icarus Verilog**.

### Compile

From the project root:

```bash
iverilog -o rom_sim rtl/rom.v tb/rom_tb.v
```

### Run simulation

```bash
vvp rom_sim
```

The testbench generates a waveform file named:

```text
rom.vcd
```

## View Waveform

If GTKWave is installed:

```bash
gtkwave rom.vcd
```

Add the following signals to the waveform viewer:

```text
clk
addr
data
```

The waveform should show the ROM output changing according to the selected address.

## Expected Simulation Output

The terminal output should contain values similar to:

```text
====================================
          ROM TESTBENCH
====================================
Time    Address Data
------------------------------------
10000   0       a5
20000   1       3c
30000   2       7f
40000   3       12
50000   4       89
60000   5       45
70000   6       d2
80000   7       66
90000   8       f0
100000  9       1b
110000  10      c3
120000  11      5a
130000  12      96
140000  13      28
150000  14      bd
160000  15      e1
------------------------------------
ROM simulation completed.
====================================
```

## Applications

ROMs are commonly used for:

* Firmware storage
* Lookup tables
* Microprogrammed control units
* Character generators
* Boot code
* Constant data storage
* FPGA memory initialization

## Conclusion

A 16 x 8-bit ROM was successfully designed using Verilog HDL. The design was verified using a Verilog testbench by reading all 16 memory locations. Simulation waveforms can be viewed using GTKWave.

## Author

**Your Name**

## License

This project is intended for educational and academic purposes.
