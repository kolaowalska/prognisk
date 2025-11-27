bits 64

global suma
section .text

; EDI - n
; RSI - *tab

suma:
    xor eax, eax
    test edi, edi
    jle .exit

    mov rcx, rdi
    mov rdx, rsi

.loop:
    add eax, dword [rdx]
    add rdx, 4
    sub rcx, 1
    jnz .loop

.exit:
    ret

