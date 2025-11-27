.ORIG x3000

MESG .STRINGZ "Indtast et tocifret decimaltal: "

        LEA R0,MESG ; viser vores besked p ̊a console.
        PUTS
        
; programmerer den *første* cifre i vores two-digit-decimal.
        GETC ; skal læse cifrene..
        ST R0,DIGIT1 ; beholder værdien.
        LD R0,DIGIT1 ; genindlæs værdien.
        OUT ; viser output p̊a console.
        
; programmerer den *anden* cifre i vores two-digit-decimal.
        GETC ; skal læse char.
        ST R0,DIGIT2 ; beholder værdien.
        LD R0,DIGIT2 ; genindlæs værdien.
        OUT ; viser output p ̊a console.
        LD R0,ENDLINE ; udfører en ny linje { R0 = x0A }
        ADD R0,R0,R0
        HALT
        
; data segment - tilføjes ascii-værdierne for inputs.
    DIGIT1 .BLKW 2
    DIGIT2 .BLKW 1
    ENDLINE .FILL x0A ; decimal 10, eller en hex ’A’
.END