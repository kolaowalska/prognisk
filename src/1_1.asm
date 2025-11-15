section .data
    prompt db "jak masz na imie?", 0ah
    prompt_len equ $ - prompt

    input_len equ 20
    greeting db "witaj, "
    buf times input_len db "x"
    greeting_len equ $ - greeting 

section .text 
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt 
    mov rdx, prompt_len
    syscall 

    mov rax, 0
    mov rdi, 0
    mov rsi, buf
    mov rdx, input_len
    syscall

    mov rdx, rax
    add rdx, 7

    mov rax, 1
    mov rdi, 1
    mov rsi, greeting 
    ; mov rdx, greeting_len
    syscall 

    mov rax, 60
    mov rdi, 0
    syscall