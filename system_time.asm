; napisz program, ktory odczyta czas systemowy i wypisze aktualna godzine.

section .data
    msg db "current time: ", 0 ; format: Hourhour:Minmin:Secsec
    newline db 0ah
    colon db ":", 0
    sec db 0
    Sec db 0
    min db 0
    Min db 0
    hour db 0 
    Hour db 0
    time dq 0

section .text
    global _start

_start:
    mov rax, 201 
    xor rdi, rdi ; tu czyscimy (time=NULL)
    syscall
    mov [abs time], rax 
    add qword [abs time], 7200 ; UTC+2

    mov rax, [abs time] 
    mov rbx, 10 
    xor rdx, rdx ; czyscimy rdx bo rdx:rax / rbx -> wynik w rax, reszta w rdx
    div rbx 
    mov [abs sec], dl 
    mov [abs time], rax 

    mov rax, [abs time] 
    mov rbx, 6
    xor rdx, rdx
    div rbx
    mov [abs Sec], dl
    mov [abs time], rax

    mov rax, [abs time] 
    mov rbx, 10 
    xor rdx, rdx 
    div rbx 
    mov [abs min], dl 
    mov [abs time], rax 

    mov rax, [abs time] 
    mov rbx, 6
    xor rdx, rdx
    div rbx
    mov [abs Min], dl
    mov [abs time], rax

    mov rax, [abs time] 
    mov rbx, 24
    xor rdx, rdx 
    div rbx 
    mov rax, rdx ; bedziemy uzywac reszty jako nowej dzielnej

    mov rbx, 10
    xor rdx, rdx
    div rbx
    mov [Hour], al
    mov [hour], dl 

    add byte [abs Sec], '0'
    add byte [abs sec], '0'
    add byte [abs min], '0'
    add byte [abs Min], '0'
    add byte [abs hour], '0'
    add byte [abs Hour], '0'

    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, 14
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, Hour
    mov rdx, 1
    syscall
    mov rsi, hour
    syscall

    mov rsi, colon
    mov rdx, 1
    syscall

    mov rsi, Min
    syscall
    mov rsi, min
    syscall

    mov rsi, colon
    mov rdx, 1
    syscall

    mov rsi, Sec
    syscall
    mov rsi, sec
    syscall

    mov rsi, newline
    mov rdx, 1
    syscall

    mov rax, 60 
    xor rdi, rdi
    syscall
    
