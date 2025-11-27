        .ORIG x3000
            LD R0, A
            LD R1, B
X:          NOT R2, R0 ;gemmer den i R2.
            ADD R2, R2, #1 ;stigende værdier i R2 og gemmer den der.
            ADD R2, R2, R1
            BRz DONE ;branch-done.
            ADD R1, R1 ,#-1
            ADD R0, R0, #1 ;tilføjer 1 til R0 og gemmer den der.
            BRnzp   X
DONE:       ST R1, C
            TRAP X25
A:          .BLKW 1
B:          .BLKW 1
C:          .BLKW 1
        .END