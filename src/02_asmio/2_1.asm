%include "asm64_io.inc"

segment .data
    n dq 17
    prompt db "podaj liczbe...", 0ah
    prompt_len equ $ - prompt

    prime_msg db "liczba jest pierwsza", 0ah
    prime_len equ $ - prime_msg

    nonprime_msg db "liczba nie jest pierwsza", 0ah
    nonprime_len equ $ - nonprime_msg

segment .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt
    mov rdx, prompt_len

    mov r9, qword [n]

    cmp r9, 2
    jl for_loop.nonprime ; jesli n < 2, to n nie moze byc pierwsze
    je for_loop.prime ;  jesli n = 2, to n jest pierwsze

    test r9, 1 ; jesli n > 2 oraz n % 2 == 0, to n nie moze byc pierwsze
    jz for_loop.nonprime

    mov rcx, 3

for_loop:
    mov r8, rcx ; r8 = i
    imul r8, r8 ; warunek i * i > n
    cmp r8, r9
    jg .prime

    mov rax, r9
    xor rdx, rdx
    div rcx

    test rdx, rdx ; jesli reszta z dzielenia przez jakakolwiek mniejsza liczbe = 0
    jz .nonprime

    add rcx, 2 ; inkrementacja o 2 bo nie ma sensu sprawdzac parzystych
    jmp for_loop

.prime:
    mov rax, 1
    mov rdi, 1
    mov rsi, prime_msg
    mov rdx, prime_len
    syscall

    jmp exit

.nonprime:
    mov rax, 1
    mov rdi, 1
    mov rsi, nonprime_msg
    mov rdx, nonprime_len
    syscall

exit:
    mov rax, 60
    xor rdi, rdi
    syscall
