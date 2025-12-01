bits 64

section .text
    global iloczyn

iloczyn:
    push rbp
    mov rbp, rsp
    push rbx
    push r10

    test rdi, rdi ; n
    jle .exit

    xor rax, rax
    mov rax, 1 ; domyslna wartosc zwrotna
    xor rbx, rbx ; iterator i = 0

    ; if(ologia):
    cmp rbx, rdi
    jge .check_stack
    imul rax, rsi ; #1
    add rbx, 1

    cmp rbx, rdi
    jge .check_stack
    imul rax, rdx ; #2
    add rbx, 1

    cmp rbx, rdi
    jge .check_stack
    imul rax, rcx ; #3
    add rbx, 1

    cmp rbx, rdi
    jge .check_stack
    imul rax, r8 ; #4
    add rbx, 1

    cmp rbx, rdi
    jge .check_stack
    imul rax, r9 ; #5
    add rbx, 1

.check_stack:
    cmp rbx, rdi ; jesli wykorzystalismy n argumentow, konczymy
    jge .exit

    ; stosik:
    ; [rbp] <- stary wskaznik rbp
    ; [rbp + 8] <- adres powrotu
    ; [rbp + 16] <- pierwszy argument na stosie (6. liczba przy n > 5)
    lea r10, [rbp + 16]

.loop:
    cmp rbx, rdi
    jge .exit

    mov rdx, [r10]
    imul rax, rdx
    add r10, 8

    add rbx, 1
    jmp .loop

.exit:
    pop r10
    pop rbx
    leave
    ret
