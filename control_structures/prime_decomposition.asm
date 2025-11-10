; napisac program wypisujacy rozklad zadanej liczby na czynniki pierwsze.

%include "asm64_io.inc"

segment .data
    in_prompt db "wpisz liczbe n:  ", 0 
    out_prompt db "rozklad na czynniki pierwsze: ", 0

segment .bss

segment .text
    global MAIN

MAIN:
    enter 0,0 
    ; RCX - liczba n ktora chcemy rozlozyc na czynniki pierwsze
    ; RBX - dzielnik ktory bedziemy inkrementowac poczawszy od wartosci 2

    dump_regs 1
    push 0;
    call print_nl
    mov rax, in_prompt
    call print_string
    
    call read_int ; wczytujemy n
    mov rcx, rax 
    mov rbx, 2

    mov rax, out_prompt
    call print_string
    call print_nl
    mov rax, rcx ; przeniesienie n do rax zeby wykonywac dzielenie

    while_loop:
    cmp rax, 1
    je end_while

    mov rsi, rax ; kopiujemy rax do rsi zeby moc odzyskac wartosc potem
    xor rdx, rdx
    div rbx ; dzielimy rax przez obecny dzielnik

    cmp rdx, 0 
    jne not_divisible 

    mov rcx, rax ; jesli reszta = 0, to polprodukt kopiujemy do rcx
    mov rax, rbx 
    call println_int ; wypisujemy dzielnik ktory dal reszte 0 jako czynnik pierwszy
    mov rax, rcx ; polprodukt wraca do rax przed nastepna iteracja petli
    jmp while_loop

    not_divisible: ; jesli reszta != 0, to inkrementujemy dzielnik o 1 i probujemy dalej
    mov rax, rsi
    inc rbx
    jmp while_loop

    end_while:
    mov rax, 60
    mov rdi, 0
    syscall
