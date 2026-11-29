// =============================================================================
// NAND TO TETRIS CAPSTONE — MAKE THE COMPUTER DRAW A BOX
// Student: Kasak | Roll Number: 2501730392 | K = 92
// K mod 3 = 2: assembler warns on duplicate labels and preserves the first.
// K mod 4 = 0: words per row = (K mod 4) + 1 = 1; width = 16 pixels.
// Start row = K = 92; height = 20 rows (92 through 111).
// SCREEN start = 16384 + 32*92 = 19328.
// Last row address = 16384 + 32*111 = 19936.
// While a key is pressed, draw the box black; otherwise clear it.
// =============================================================================

(MAIN_LOOP)
    @KBD
    D=M
    @KEY_PRESSED
    D;JNE

(KEY_RELEASED)
    @color
    M=0
    @DRAW_BOX
    0;JMP

(KEY_PRESSED)
    @color
    M=-1

(DRAW_BOX)
    @19328
    D=A
    @row_addr
    M=D

    @20
    D=A
    @rows_left
    M=D

(ROW_LOOP)
    @rows_left
    D=M
    @MAIN_LOOP
    D;JLE

    @color
    D=M
    @row_addr
    A=M
    M=D

    @32
    D=A
    @row_addr
    M=D+M

    @rows_left
    M=M-1
    @ROW_LOOP
    0;JMP
