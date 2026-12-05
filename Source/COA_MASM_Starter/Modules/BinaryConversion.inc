; BinaryConversion.asm
; ConvertBinary: binaryString (ASCII '0'/'1') -> binaryDigits (0/1)

ConvertBinary PROC
    mov esi, OFFSET binaryString
    mov edi, OFFSET binaryDigits
    mov ecx, 8

convertLoop:
    mov al, [esi]
    sub al, '0'
    mov [edi], al
    inc esi
    inc edi
    loop convertLoop

    ret
ConvertBinary ENDP
