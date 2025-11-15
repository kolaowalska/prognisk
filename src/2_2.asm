%include "asm64_io.inc"
; gcc -no-pie example.o asm64_io.o -o example

segment .data
    x dq -2137
    text db "0000000000", 0ah, 0
    len equ $ - text
    sgn db "-"

segment .text
    global MAIN

MAIN:
    enter 0,0 
    push 0;
    call print_nl
    ; x - liczba typu signed
    ; RBX - modulo do wykonania na kazdej cyfrze 
    ; RDI - rejestr do przechowywania liczb do zapisania na wyjscie
    ; RCX - rejestr znaku domyslnie ustawiony na 0

    mov rax, [rel x]
    mov rbx, 10 

    mov rdi, text + len - 2 ; indeks pozycji do wpisania kolejnej cyfry
    mov rcx, 0

    test rax, rax ; jesli liczba jest ujemna, zapisujemy to w rcx 
    jge while_loop ; i negujemy liczbe zeby wynik dzielenia byl dodatni

    mov rcx, 1
    neg rax

while_loop:
    xor rdx, rdx
    div rbx ; wykonujemy modulo tutaj 

    add rdx, '0' ; zeby moc wypisac na ekran
    
    ; mov [text + rcx], dl
    mov [rdi], dl ; dl wystarczy bo i tak wynik mod 10 bedzie jednocyfrowy
    dec rdi ; przesuwamy indeks o 1 w lewo

    test rax, rax ; warunek stopu - liczba dziesiatek wynosi 0
    jnz while_loop

end_function:
    test rcx, rcx ; sprawdzamy rejestr znaku zeby wiedziec czy wypisac -
    jz print_output

    mov al, [rel sgn]
    mov [rdi], al
    dec rdi

print_output:
    inc rdi ; wskaz na pierwszy znak liczby (tzn - albo pierwsza cyfra)
    mov rax, rdi ; rax = wskaznik na ten string z liczba

    call println_string

    mov rax, 60
    mov rdi, 0
    syscall
