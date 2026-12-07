
; MASM-P05 - Member 4 (Output & Display)
; Modules/Output.asm

DisplayResults PROC

    ; Program title
    mov edx, OFFSET titleText
    call WriteString
    call Crlf

    ; 1) Binary string
    COA_PrintText binaryLabel, binaryString

    ; 2) Binary digits
    COA_PrintArray digitsLabel, binaryDigits, 8, 1, 0, 0

    ; 3) Accumulation trace
    COA_PrintArray traceLabel, partialValues, 8, 2, 0, 0

    ; 4) Decimal value
    COA_PrintArray decimalLabel, decodedValue, 1, 2, 0, 0

    ; 5) Hexadecimal value
    COA_PrintArray hexLabel, decodedValue, 1, 2, 0, 1

    ret

DisplayResults ENDP
