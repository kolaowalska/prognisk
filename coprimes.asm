; napisz program, ktory dla danej liczby n i przedziału [a, b] wyszuka oraz wypisze na ekran wszystkie liczby z przedzialu [a,b] wzglednie pierwsze z n.
%include "asm64_io.inc"

segment .data
    n_prompt db "wpisz liczbe n:  ", 0 
    interval_prompt db "wpisz kolejno lewy i prawy koniec przedzialu [a, b]: ", 0

segment .bss

segment .text
    global MAIN

MAIN:
    enter 0,0 
    push 0;
    call print_nl
    ; RSI - liczba n
    ; RCX, RDI - lewy, prawy kraniec przedzialu

    mov rax, n_prompt
    call print_string
    
    call read_int ; wczytujemy n
    mov rsi, rax 
    
    mov rax, interval_prompt
    call print_string

    call read_int
    mov rcx, rax ; wczytujemy a do RCX
    call read_int
    mov rdi, rax ; wczytujemy b do RDI

    cmp rcx, rdi
    jle after_swap

    mov rax, rcx ; jesli a > b to jeszcze zamieniamy kolejnosc
    mov rcx, rdi
    mov rdi, rax

after_swap:
    mov rax, rcx ; inicjalizacja iteratora petli, i := a

    cmp rax, 1 ; sprawdzenie czy i >= 2 zeby nie iterowac po liczbach ktore nie sa pierwsze
    jge function
    mov rax, 2

function:
    cmp rax, rdi ; warunek stopu petli - jesli przeszlismy caly przedzial to konczymy petle
    jg end_function

    ; na tym etapie mamy i w rax oraz n w rsi, gdzie i <= n
    ; bedziemy wykonywac gcd(n, i)

    mov r8, rax ; kopiujemy i do r8
    mov r9, rsi ; kopiujemy n do r9

gcd:
    cmp rax, rsi
    je gcd_end

    ; if (rax >= rsi) rax -= rsi; else rsi -= rax
    jae rax_ge_rsi
    sub rsi, rax
    jmp gcd

rax_ge_rsi:
    sub rax, rsi
    jmp gcd

gcd_end:
    cmp rax, 1
    jne continue

    mov rax, r8 ; rax := oryginalne i ktore jest wzglednie pierwsze z n
    call println_int

continue:
    mov rax, r8 ; rax <- i bo bedziemy inkrementowac 
    mov rsi, r9 ; rsi <- n
    inc rax
    jmp function

end_function:
    mov rax, 60
    mov rdi, 0
    syscall



 
