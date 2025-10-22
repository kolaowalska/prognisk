; napisz program, ktory wczyta dwie liczby (jednocyfrowe), wymnozy je ze soba i wyswietli wynik.

section .data
    x db 0
    y db 0
    result db 0, 0
    newline db 0ah

section .text 
    global _start

_start:
    mov rax, 0
    mov rdi, 0
    mov rsi, x 
    mov rdx, 2
    syscall 

    mov al, [abs x]
    sub al, '0'
    mov [abs x], al

    mov rax, 0
    mov rdi, 0
    mov rsi, y
    mov rdx, 2
    syscall

    mov al, [abs y]
    sub al, '0'
    mov [abs y], al

    mov al, [abs x]
    mov bl, [abs y]
    imul bl ; wynik mnozenia teraz jest w al

    mov bl, 10 ; wiec w bl mozemy wsadzic 10 do odjecia
    xor ah, ah ; zerujemy AH zeby moc zapisac wynik potencjalnie 2-bajtowy
    div bl ; dzielimy wynik na cyferki tzn liczbe dziesiatek i jednostek

    add al, '0'
    add ah, '0'
    mov [abs result], al
    mov [abs result + 1], ah ; dzieki podzieleniu cyferki w wyniku sa teraz obok siebie

    mov rax, 1
    mov rdi, 1
    mov rsi, result
    mov rdx, 2
    syscall 

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall 

    mov rax, 60
    xor rdi, rdi
    syscall

