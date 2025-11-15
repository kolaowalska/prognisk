%include "asm64_io.inc"

section .data
    cipher db "ga","de","ry","po","lu","ki", " -", 0, 0
    decrypted db "ala ma kota", 0ah, 0
    encrypted db "123 gug-mg-iptg", 0ah, 0
    arrow db " ---> ", 0

section .text
    global MAIN

; RDI = &cipher
; AL = char

find_char:
    push rdi
    mov rsi, rdi

.scan_pair:
    mov ax, [rsi] ; przenosimy pare liter z szyfru do ax
    test ax, ax ; warunek stopu
    je .not_found

    cmp al, dl ; jesli pierwsza litera pasuje, zwracamy druga
    je .return_second

    cmp ah, dl ; jesli druga litera pasuje, zwracamy pierwsza
    je .return_first

    add rsi, 2 ; i++ 
    jmp .scan_pair

.return_first:
    movzx eax, al ; ladujemy pierwsza litere do eax
    jmp .exit

.return_second:
    movzx eax, ah ; ladujemy druga litere do eax
    jmp .exit

.not_found:
    movzx eax, dl ; zwracamy to samo, co dostalismy na wejsciu

.exit:
    pop rdi
    ret

encrypt:
    ; RDI = &cipher
    ; RSI = &str

    push rbx
    mov rbx, rsi

.loop:
    mov dl, [rbx] ; ladujemy do dl obecny char
    test dl, dl ; jesli pusty, konczymy
    jz .exit

    call find_char

    mov [rbx], al ; zapisujemy odpowiadajacy char 
    inc rbx ; przesuwamy sie na kolejna litere 
    jmp .loop
    
.exit:
    pop rbx
    ret

MAIN: 
    enter 0,0

    mov rax, decrypted
    call print_string

    mov rax, arrow
    call print_string

    lea rdi, [rel cipher]
    lea rsi, [rel decrypted]
    call encrypt

    mov rdi, decrypted
    mov rax, rdi
    call print_string

    call print_nl

    mov rax, encrypted
    call print_string

    mov rax, arrow
    call print_string

    lea rdi, [rel cipher]
    lea rsi, [rel encrypted]
    call encrypt

    mov rax, encrypted
    call print_string

    mov rax, 60
    xor rdi, rdi
    syscall
