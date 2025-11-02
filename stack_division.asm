; zaimplementowac program wczytujacy liczby clkowite ze znakiem i odkladajacy je na stos az do wczytania 0 a nastepnie liczby calkowitej A.
; program powinien wypisac liczbe wczytanych liczb podzielnych przez A.

%include "asm64_io.inc"

segment .data
    prompt db "wpisuj liczby calkowite ze znakiem!!  ", 0
    ; RBX - liczba a
    ; RCX - licznik wczytanych liczb podzielnych przez a
    
segment .text
    global MAIN

MAIN:
    push 0 ; 0 jest "wskaznikiem" na poczatek wczytywanych liczb
    mov rcx, 0
    mov rax, prompt
    call print_string

read_loop:
    call read_int

    test eax, eax
    jz read_a ; 0 -> koniec liczb, wczytaj a

    push rax ; dodaj liczbe na stos
    jmp read_loop

read_a:
    call read_int
    mov rbx, rax

div_loop:
    pop rax ; zdejmij liczbe ze stosu

    test eax, eax ; jesli zdjelismy juz wszystko, zakoncz petle
    jz end

    xor rdx, rdx 
    cdq ; przedluzenie znaku eax -> edx:eax
    idiv ebx

    test edx, edx
    jnz div_loop ; jesli reszta != 0, bierzemy kolejna liczbe

    inc rcx ; jesli reszta == 0, to rcx++
    jmp div_loop

end:
    mov rax, rcx
    call println_int

    mov rax, 60
    mov rdi, 0
    syscall
