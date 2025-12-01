bits 64

section .text
    global suma

; EDI - n
; RSI - *tab

suma:
    xor rax, rax
    test edi, edi
    jle .exit

    mov rcx, rdi ; dlaczego to dziala?
    mov rdx, rsi

.loop:
    add rax, [rdx]
    add rdx, 4
    sub rcx, 1
    jnz .loop

.exit:
    ret

