section .data
    tab dw -4, 3, -10, 7, 12
    len equ ($ - tab) / 2

section .bss
    dest resb len

section .text
    global _start

_start:
    push ebp
    mov ebp, esp
    push ebx

    xor ecx, ecx

.retrieve:
    cmp ecx, len
    jge .prep_step

    movsx eax, word [tab + ecx * 2]
    test eax, 1
    jnz .odd

.even:
    sar eax, 1
    jmp .process

.odd:
    imul eax, 3

.process:
    push eax
    add ecx, 1
    jmp .retrieve

.prep_step:
    xor ecx, ecx

.fill:
    cmp ecx, len
    jge .exit

    pop eax
    mov [dest + ecx], al
    inc ecx
    jmp .fill

.exit:
    pop ebx
    mov esp, ebp
    pop ebp
    ret
