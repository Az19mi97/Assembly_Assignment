.ORIG x3000
    LD R0, A ; Copy A into R0
    ADD R3, R0, x0 ; Copy R0 into R3
    LEA R0 isPrime
    
; The LOOP implements: R0 <- R0 + 23 * x, (x is in this case value A which is either 0 or 1)
    BRz DISPLAY
    ADD R0, R0, #10
    ADD R0, R0, #10
    ADD R0, R0, #3 ; ADD 23 to pass onto next string message in isPrime
    ADD R3, R3, #-1 ; Decrements loop variable
    
DISPLAY PUTS
        HALT
isPrime     .STRINGZ "The number is not prime" ; if A is 0
            .STRINGZ "The number is prime " ; if A is 1
A           .BLKW 1
.END