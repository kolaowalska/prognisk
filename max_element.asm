; zaimplementowac funkcje szukajaca elementu maksymalnego w tablicy liczb typu int (32-bitowe). przed wywolaniem funkcji na stosie znajduje sie liczba elementow tablicy i wskaznik na pierwszy element tablicy.
; funkcja powinna samodzielnie posprzatac te dane ze stosu (prosze uwazac na adres powrotu). po powrocie z funkcji element maksymalny powinien znajdowac sie w rejestrze RAX.

%include "asm64_io.inc"
default rel

section .data
    ans db "najwiekszy element tablicy: ", 0ah, 0
    tab1 dd 4, -5, 91, 44, 104, 4
    tab2 dd -1, -2, -3, -5

section .text
    global MAIN

; STACK:
; [rbp + 0] <--- stare rbp
; [rbp + 8] <--- return rip
; [rbp + 16] <--- liczba elementow w tablicy
; [rbp + 24] <--- wskaznik na pierwszy int32 w tablicy

find_max:
    push rbp ; wrzucamy base pointer na stos zeby go zapamietac
    mov rbp, rsp ; traktujemy stack pointer jako base pointer

    push rbx ; bo bedziemy uzywac
    push rsi ; bo bedziemy uzywac

    mov rcx, [rbp + 16] ; kopiujemy liczbe elementow do rcx
    mov rbx, [rbp + 24] ; przechowujemy wskaznik na tablice w rbx

    test rcx, rcx ; jesli tablica jest pusta, konczymy
    jz empty

    mov eax, dword [rbx] ; ladujemy pierwszy element do eax, dword bo 4 bajty
    movsxd rax, eax ; przenosimy do rax

    dec rcx ; pierwszy element juz obsluzylismy
    jz done ; jesli nic nie zostalo, konczymy

    xor rsi, rsi ; rsi bedzie indeksem tablicy
    inc rsi ; zaczynamy od drugiego elementu

loop:
    mov edx, dword [rbx + rsi * 4] ; bierzemy kolejny element, int32 to 4 bajty
    movsxd rdx, edx

    cmp rax, rdx ; porownujemy z najwiekszym elementem ktory jest w rax
    jge next
    mov rax, rdx ; if (rax < rdx), rax = rdx

next: 
    inc rsi
    dec rcx
    jnz loop

done:
    pop rsi ; przywracamy stare rsi
    pop rbx ; przywracamy stare rbx
    leave ; mov rsp, rbp + pop rbp
    ret

empty:
    xor rax, rax
    jmp done

MAIN:
    lea rax, [rel tab1]
    push rax
    push qword 6
    call find_max
    add rsp, 16

    call println_int

    lea rax, [rel tab2]
    push rax
    push qword 4
    call find_max
    add rsp, 16

    call println_int

    mov rax, 60
    xor rdi, rdi
    syscall
