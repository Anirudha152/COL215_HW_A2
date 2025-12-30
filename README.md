# COL215 Hardware Assignment 2: Controlling a 7 Segment Display using VHDL

**Authors:** Aditya Narware, Anirudha Saraf

## Project Description

This project implements a digital logic design to control the 7-segment displays on a Basys 3 FPGA board using VHDL. The project is divided into two main components:
1.  **Single Display:** A combinational circuit that accepts a 4-bit hexadecimal input and drives a single digit on the 7-segment display.
2.  **Multiple Display:** An extension of the design that uses time-division multiplexing to drive all four digits of the display simultaneously, showing four distinct hexadecimal numbers.

## Objectives

* Design a combinational circuit to decode a 4-bit binary input (switches) into a 7-bit output for a 7-segment display.
* Implement active-low logic for the Basys 3 common-anode display.
* Extend the design to control four displays using a multiplexing scheme.
* Implement a clock divider to step down the internal 100MHz clock to a refresh rate (approx. 1kHz) suitable for the persistence of vision effect.

## Methodology

### 1. Single Display Module
The single display module functions as a hexadecimal-to-7-segment decoder.
* **Input:** 4-bit binary input from the slide switches.
* **Logic Minimization:** K-Maps were used to derive the Sum of Products (SOP) for each of the 7 segments (a-g) based on the truth table for hexadecimal digits (0-F).
* **Active-Low Implementation:** The Basys 3 uses active-low cathodes and anodes. The derived logic was inverted in VHDL to ensure a logic '0' turns a segment ON.

### 2. Multiple Display Module
To display four different digits using shared cathode lines, the system uses time-division multiplexing.
* **Multiplexing:** Four 4x1 Multiplexers select the 4-bit data for the current digit.
* **Clock Module:** The on-board 100MHz clock is divided to generate a lower frequency clock (approx. 1kHz). This clock cycles through the anode signals, activating one display at a time in rapid succession, creating the illusion that all four are active simultaneously.
* **Coordination:** The anode activation and data selection are synchronized to ensure the correct digit is displayed on the correct 7-segment block.

## File Structure

The project is organized as follows:

* `sources/single_display.vhd` - VHDL source for the single digit decoder.
* `sources/multiple_display.vhd` - Top-level entity for the 4-digit display.
* `sources/single_display_component.vhd` - Component module used within the multiple display design.
* `sources/clock.vhd` - Clock divider logic.
* `constraints/basys3_single.xdc` - Constraints file for the single display implementation.
* `constraints/basys3_multiple.xdc` - Constraints file for the multiple display implementation.
* `simulations/` - Testbench files for single display, multiple display, and clock modules.

## Truth Table

The following logic is implemented for the 7-segment decoder (Active Low Logic: 0 = ON, 1 = OFF).

| Hexadecimal | Binary Input | Seg 0 | Seg 1 | Seg 2 | Seg 3 | Seg 4 | Seg 5 | Seg 6 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 0 | 0000 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 1 | 0001 | 1 | 0 | 0 | 1 | 1 | 1 | 1 |
| 2 | 0010 | 0 | 0 | 1 | 0 | 0 | 1 | 0 |
| 3 | 0011 | 0 | 0 | 0 | 0 | 1 | 1 | 0 |
| 4 | 0100 | 1 | 0 | 0 | 1 | 1 | 0 | 0 |
| 5 | 0101 | 0 | 1 | 0 | 0 | 1 | 0 | 0 |
| 6 | 0110 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 7 | 0111 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |
| 8 | 1000 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 1001 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| A | 1010 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| B | 1011 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| C | 1100 | 0 | 1 | 1 | 0 | 0 | 0 | 1 |
| D | 1101 | 1 | 0 | 0 | 0 | 0 | 1 | 0 |
| E | 1110 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| F | 1111 | 0 | 1 | 1 | 1 | 0 | 0 | 0 |

## Resource Utilization

The design was synthesized for the Artix-7 FPGA on the Basys 3 board.

### Single Display Module

| Site Type | Used | Available | Utilization % |
| :--- | :--- | :--- | :--- |
| Slice LUTs | 4 | 20800 | < 1% |
| Bonded IOB | 15 | 106 | 14% |
| OBUF | 11 | - | - |
| LUT4 | 7 | - | - |

### Multiple Display Module

| Site Type | Used | Available | Utilization % |
| :--- | :--- | :--- | :--- |
| Slice LUTs | 27 | 20800 | < 1% |
| Slice Registers | 35 | 41600 | < 1% |
| Bonded IOB | 28 | 106 | 26% |
| BUFGCTRL | 1 | 32 | 3% |

## Disclaimer
This code was developed as part of an academic assignment for the COL215 course at IIT Delhi. It is intended for educational purposes and was completed in September 2024, it is no longer being actively updated or maintained, please reach out to me over email or linkedin for any queries. Please cite appropriately if used in research or projects. Please refer to the included report for more details