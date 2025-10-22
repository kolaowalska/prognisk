; napisz program w asemblerze sprawdzajacy, czy dana liczba jest pierwsza.

section .data 
    prime db "liczba jest pierwsza", 0ah
    prime_len equ $ - prime

    composite db "liczba nie jest pierwsza", 0ah
    composite_len equ $ - composite

section .text
    global _start

_start:
    mov ecx, 2
    mov ebx, 17

    for_loop: 
    mov eax, 17
    xor edx, edx
    idiv ecx

    cmp edx, 0
    jz .break

    add ecx, 1
    cmp ecx, ebx
    jl for_loop

    mov rax, 1
    mov rdi, 1
    mov rsi, prime 
    mov rdx, prime_len
    syscall 

    jmp finish

    .break:
    mov rax, 1
    mov rdi, 1
    mov rsi, composite 
    mov rdx, composite_len
    syscall 

    finish:

    mov rax, 60 
    xor rdi, rdi
    syscall

