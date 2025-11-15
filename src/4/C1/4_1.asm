section .data
    input db "%d %d", 0
    zerodiv db "0", 10, 0
    answer db "%d", 10, 0
    a dd 0
    b dd 0

section .text
    extern printf, scanf
    global main

main:
    push ebp
    mov ebp, esp

    push b
    push a
    push input
    call scanf
    add esp, 12

    cmp dword [b], 0
    je .division_by_zero

    mov eax, [a] ; dzielna jest pierwszym argumentem
    cdq ; bez tego jest floating point exception?
    idiv dword [b] ; drugi argument to dzielnik

    push eax
    push answer
    call printf
    add esp, 8
    jmp .exit

.division_by_zero:
    push zerodiv
    call printf
    add esp, 4

.exit:
    mov esp, ebp
    pop ebp

    xor eax, eax
    ; leave
    ret

; nasm -o 4_1.obj -felf 4_1.asm
; gcc -m32 -no-pie 4_1.obj -o 4_1