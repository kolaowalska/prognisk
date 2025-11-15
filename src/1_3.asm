section .data 
    nazwa db "plik.txt", 0
    deskryptor dq 0
    napis db "napis", 0ah
    dlugosc equ $ - napis

section .text
    global _start

_start:
    xor rdx, rdx
    mov rax, 2
    mov rdi, nazwa
    mov rsi, 2102o  ; 2000 + 100 + 2
    mov rdx, 644o   ; 400 + 200 + 40 + 4
    syscall

    mov [abs deskryptor], rax
    mov rax, 1
    mov rdi, [abs deskryptor]
    mov rsi, napis
    mov rdx, dlugosc 
    syscall

    mov rax, 3
    mov rdi, [abs deskryptor]
    syscall

    mov rax, 60
    mov rdi, 0
    syscall
