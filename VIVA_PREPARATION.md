# NAND TO TETRIS — VIVA PREPARATION
**Student:** Kasak | **Roll:** 2501730392 | **K:** 60  
**K mod 3 = 0** (export symbols) | **K mod 4 = 0** (one word / 16 pixels)

## 1. What is the Hack computer?
A 16-bit computer architecture used in Nand to Tetris. It contains a CPU, instruction ROM, and memory-mapped data memory.

## 2. What does CPU.hdl do?
It decodes instructions, uses the ALU and registers to perform operations, writes results to memory, and controls the program counter.

## 3. What does Memory.hdl do?
It routes memory requests to RAM, the screen buffer, or the keyboard register according to the address.

## 4. What is an assembler?
An assembler translates symbolic assembly instructions into 16-bit binary machine instructions.

## 5. Why are two passes used?
Pass one records label addresses. Pass two translates instructions after all labels are known, so forward references can be resolved.

## 6. What is the K-dependent feature in this project?
K is 60, and 60 mod 3 = 0. Therefore the Python assembler writes user-defined labels and variables, together with their addresses and types, to `symbols.txt`.

## 7. How are variables allocated?
A new variable is assigned the next available RAM address, starting at address 16.

## 8. How is the box position calculated?
The last two roll-number digits give K = 92. A screen row contains 32 words, so the starting address is SCREEN + 32 × 92 = 16384 + 1920 = 19328.

## 9. What is the box size?
K mod 4 = 0, so words per row = 0 + 1 = 1. Each word represents 16 pixels. The box is therefore 16 pixels wide and 20 rows tall, spanning rows 92–111.

## 10. How does keyboard control work?
The program reads KBD at address 24576. If it is non-zero, the color variable is set to -1 (black). If it is zero, color is set to 0 (white).

## 11. Why does the row pointer increase by 32?
There are 512 pixels in each screen row and 16 pixels per word, giving 512 / 16 = 32 words per row. Adding 32 moves to the same horizontal position on the next row.

## 12. What does Box.hack contain?
It contains the 16-bit machine instructions generated from `Box.asm` by the included Python assembler.

## 13. How do you run the program?
Run `python3 assembler.py Box.asm`, then load `Box.hack` into the official CPU Emulator.

## 14. How could you move the box down?
Increase the starting row K and recalculate the start address using SCREEN + 32 × row.

## 15. How could you make the box wider?
Write to additional consecutive screen words in each row and update the width calculation.

## 16. What did you learn?
I learned how HDL hardware, CPU execution, memory-mapped I/O, assembly instructions, machine code, and assembler symbol resolution work together.
