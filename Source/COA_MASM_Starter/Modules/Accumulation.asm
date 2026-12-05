.code

CalculateAccumulation PROC

    
.code

CalculateAccumulation PROC

    ; Initialize accumulator
    mov eax, 0

    ; Set array pointers
    mov esi, OFFSET binaryDigits
    mov edi, OFFSET partialValues

    ; Process 8 digits
    mov ecx, 8

AccumulationLoop:

    ; V_new = V_old + V_old + d
    add eax, eax

    ; Read current binary digit
    movzx ebx, BYTE PTR [esi]

    ; Add current digit
    add eax, ebx

    ; Store partial result
    mov WORD PTR [edi], ax

    ; Move to next elements
    inc esi
    add edi, 2

    ; Repeat 8 times
    loop AccumulationLoop

    ; Store final result
    mov decodedValue, ax

    ret

CalculateAccumulation ENDP


    ret

CalculateAccumulation ENDP
