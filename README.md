# Assignment 1: Numeric Data Inspector

## A. Project Overview
In this assignment, i declared different sized variables in .data section. Made empty variables in .bss for copies. Used registers. Saved variables as copies. Made arithmetics. And did debugging. 

## B. Environment and Program Structure
- Environment: SASM, NASM assembler, x64 mode, Intel syntax.
- `.data` holds variables , `.bss` holds empty , `.text` holds main logic and operatoins like mov, add, div.
- Registers are storage cells to make calculations and memory is for holding data like variables and results. 

## C. Data Representation
| Variable | Directive | Size (bytes) | Hex | Binary |
|---|---|---|---|---|
| byte_value | db | 1 | 0x2A | 00101010 |
| word_value | dw | 2 | 0x1234 | 00010010 00110100 |
| dword_value | dd | 4 | 0x12345678 | 00010010 00110100 01010110 01111000 |
| qword_value | dq | 8 | 0x1122334455667788 | 00010001 00100010 00110011 01000100 01010101 01100110 01110111 10001000 |
| first_number | dq | 8 | 0x7D | 01111101 |
| second_number | dq | 8 | 0x08 | 00001000 |
| signed_number | dq | 8 | 0xFFFFFFFFFFFFFFDB | ...11011011 |

## D. Implementation and Results
Data transfer: `movzx` is used for zero extension, `mov` for moving data starting from where to from, and parts of registers (`al`, `bx`, `ecx`) are used because there is different data sizes and they are used to fill them correctly.
Arithmetic: `add`, `sub`, `imul`, `div`. Before `div` I clear `rdx` because division is made as rdx:rax and if there is some incorrect value it will be wrong.

| Operation | Expected | Actual |
|---|---|---|
| 125 + 8 | 133 | 133 |
| 125 - 8 | 117 | 117 |
| 125 * 8 | 1000 | 1000 |
| 125 / 8 | 15, remainder 5 | 15, remainder 5 |
| -37 + 8 | -29 | -29 |

![Registers after loading](docs/screenshots/loaded_registers.png)
![Results in memory](docs/screenshots/results.png)
![Little-endian bytes](docs/screenshots/little_endian.png)

## E. How to Assemble and Run
1. Install SASM.
2. Settings -> Build: assembler NASM, mode x64.
3. Open `src/numeric_inspector.asm`.
4. Build and run.

## F. Reflection
With this project I learned about sections, like .data, .bss and .text. Also, about diferent data types, registers, memory, and how to use information with mov, imul, add, div.