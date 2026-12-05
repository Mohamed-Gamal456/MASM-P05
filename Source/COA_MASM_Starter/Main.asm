
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    ; Input
    binaryString BYTE "10100101",0

    ; Results
    binaryDigits BYTE 8 DUP(0)
    partialValues WORD 8 DUP(0)
    decodedValue WORD 0

    ; Output labels
    titleText BYTE "Binary Data Decoder and Accumulation Tracer",0
    binaryLabel BYTE "Binary String: ",0
    digitsLabel BYTE "Binary Digits: ",0
    traceLabel BYTE "Accumulation Trace: ",0
    decimalLabel BYTE "Decimal Value: ",0
    hexLabel BYTE "Hexadecimal Value: ",0

.code

main PROC

    ; Stage 1: Binary Conversion
    call ConvertBinary

    ; Stage 2: Accumulation
    call CalculateAccumulation

resultsReady:
    nop

    ; Stage 3: Output
    call DisplayResults

    exit

main ENDP

; Include project modules
INCLUDE Modules\BinaryConversion.asm
INCLUDE Modules\Accumulation.asm
INCLUDE Modules\Output.asm

END main
