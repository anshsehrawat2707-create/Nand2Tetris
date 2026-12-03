// ===================== Box.asm  (K = 213) =====================
// Roll no. 2501730213
// Box: row 13, 20 rows tall, 16 pixels (1 word) wide, left edge.
// Key pressed -> black box.  Key released -> box erased.
// START ADDRESS = 16384 + 32*213 + 0 = 20644
// ==============================================================

(MAIN)
    @KBD
    D=M             // D = keyboard value (0 = no key pressed)
    @BLACK
    D;JNE           // key pressed -> jump to BLACK
    @val
    M=0             // no key: val = 0 -> white (erases the box)
    @DRAW
    0;JMP
(BLACK)
    @val
    M=-1            // key pressed: 16 black pixels
(DRAW)
    @20644         // 16384 + 32*213
    D=A
    @addr
    M=D
    @20             // height = 20 rows
    D=A
    @count
    M=D
(ROW)
    @val
    D=M
    @addr
    A=M
    M=D             // write one word
    @32
    D=A
    @addr
    M=D+M           // next row down
    @count
    MD=M-1
    @ROW
    D;JGT
    @MAIN
    0;JMP