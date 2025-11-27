.ORIG x3000
        LEA R0, MSG ; Loads our message ’MSG’ on the console
        PUTS ; Prints our message ’MSG’
        GETC ; Place ASCII value of input character into R0
        ADD R3, R0, x0 ; Copy R0 into R3
        ADD R3, R3, #-16 ; Subtract 48 to get the actual value from input
        ADD R3, R3, #-16 ;
        ADD R3, R3, #-16 ;
        OUT ; Shows the first digit dec imal on the console
        LEA R0, isPrime
        
; The LOOP implements: R0 <- R0 + 2 * x, (x is the input decimal)
LOOP    BRz DISPLAY
        ADD R0, R0, #2 ;
        ADD R3, R3, #-1 ; Decrements LOOP variable
        BR LOOP
        
DISPLAY PUTS
        HALT

; data segments
MSG     .STRINGZ "Please enter a number: "
isPrime .STRINGZ "0" ; 0
        .STRINGZ "0" ; 1
        .STRINGZ "1" ; 2
        .STRINGZ "1" ; 3
        .STRINGZ "0" ; 4
        .STRINGZ "1" ; 5
        .STRINGZ "0" ; 6
        .STRINGZ "1" ; 7
        .STRINGZ "0" ; 8
        .STRINGZ "0" ; 9
.END