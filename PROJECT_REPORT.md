# NAND TO TETRIS CAPSTONE PROJECT REPORT
## Make the Computer Draw a Box

**Project:** Make the Computer Draw a Box  
**Course:** Nand to Tetris – I (ETCCNT301)  
**University:** K.R. Mangalam University  
**Student:** Kasak  
**Roll Number:** `2501730392`  
**Personal parameter:** `K = 92`

## Personal calculations

| Parameter | Calculation | Result |
|---|---|---:|
| K | Last two digits of 2501730392 | 92 |
| K mod 3 | 92 mod 3 | 2 — duplicate-label warnings; preserve first definition |
| K mod 4 | 92 mod 4 | 0 |
| Starting row | K | 92 |
| Height | Fixed by project brief | 20 rows (92–111) |
| Words per row | (K mod 4) + 1 | 1 word |
| Width | 16 × 1 | 16 pixels |
| Starting screen address | 16384 + 32 × 92 | 19328 |
| Last row | 92 + 19 | 111 |
| Last screen word | 16384 + 32 × 111 | 19936 |

## Project parts

- **Part A — Hardware:** `HDL/CPU.hdl`, `HDL/Memory.hdl`, and `HDL/Computer.hdl` implement the Hack computer.
- **Part B — Assembler:** `assembler.py` performs two-pass assembly, resolves labels, allocates variables from RAM[16], and for K mod 3 = 2 prints a warning when a label is repeated while retaining its first address.
- **Part C — Application:** `Box.asm` polls keyboard address 24576. While a key is pressed it writes -1 to one screen word per row; when released it writes 0. The rectangle occupies rows 92–111 and columns 0–15.

## Run the project

From the project root:

```bash
python3 assembler.py Box.asm
```

This creates/updates `Box.hack`. Symbol-table export is disabled for K mod 3 = 2. Open the official Nand2Tetris CPU Emulator, load `Box.hack`, and run the program. Hold a key to draw the box and release it to erase it.

For HDL checks, open the official Hardware Simulator and load the relevant `.tst` files from `HDL/`.

## Important verification note

The included test scripts are project test inputs, not proof that a simulator has been run on your computer. Run the official Hardware Simulator and CPU Emulator, inspect the results, and capture fresh evidence before submission.

## K-dependent behavior summary

- `92 mod 3 = 2`: duplicate label declarations produce a warning; the first label address remains active.
- `92 mod 4 = 0`: the box occupies one 16-bit screen word per row (16 pixels).
- Screen memory uses 32 words per row, so the box begins at `16384 + 32 × 92 = 19328`.
