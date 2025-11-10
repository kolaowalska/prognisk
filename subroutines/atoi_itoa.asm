; napisac funkcje przeksztalcajaca dany lancuch tekstowy (zakonczony zerem) na liczbe calkowita
; oraz drugą funkcje przeksztalcajaca liczbe calkowita (ze znakiem) na lancuch tekstowy
; zakonczony zerem ( np. dla liczby 123 wynikiem powinno byc “123”,0).

%include "asm64_io.inc"

section .data
    str_to_int_prompt db "--- str_to_int ---",0
    int_to_str_prompt db "--- int_to_str ---",0

    s1 db "12345",0
    s2 db "-42",0
    s3 db "987xyz",0

    lbl1 db "str_to_int('12345') = ",0
    lbl2 db "str_to_int('-42') = ",0
    lbl3 db "str_to_int('987xyz') = ",0

    lbl4 db "int_to_str(0) = ",0
    lbl5 db "int_to_str(7) = ",0
    lbl6 db "int_to_str(-901) = ",0

section .bss
    outbuf resb 32

section .text
    global MAIN

str_to_int:
    ; RAX - wyjscie
    ; RBX - iterator petli po stringu
    ; RCX - sign flag
    ; RDX - przechowuje pojedyncza cyfre
    ; DL - obecne wejscie (bajt/ASCII)

    push rbx ; bo bedziemy uzywac
    mov rbx, rax ; rbx = string

    xor rax, rax
    xor rcx, rcx

    mov dl, [rbx] ; dl = s[0]
    cmp dl, '-' ; if (dl[0] != '-') loop; else rcx++, rbx++
    jne .loop

    inc rcx 
    inc rbx ; i++

.loop:
    mov dl, [rbx] ; dl = *rbx
    test dl, dl ; jesli napotkalismy 0 na koncu, wychodzimy z petli
    jz .break

    ; sprawdzamy czy char ktory wczytalismy jest cyfra
    cmp dl, '0'
    jl .break
    cmp dl, '9'
    jg .break

    sub dl, '0'
    imul rax, rax, 10 ; rax = rax * 10 + dl

    movzx rdx, dl
    add rax, rdx

    inc rbx ; i++
    jmp .loop

.break:
    test rcx, rcx
    jz .exit
    neg rax

.exit:
    pop rbx
    ret

int_to_str:
    ; RAX - wynik dzielenia, na koncu zwraca adres wyniku
    ; RDX - reszta z dzielenia
    ; RCX - dzielnik (10)
    ; RDI - output buffer (buffer_ptr)
    ; RSI - iterator petli zapisywania 
    ; R8 - sign flag

    push rbp
    mov rbp, rsp
    sub rsp, 16 ; offset

    mov rax, rdi
    xor r8, r8
    
    test rax, rax ; if (rax >= 0) abs; else neg rax, flag = 1
    jge .abs

    neg rax
    mov r8, 1

.abs:
    lea rsi, [rsi + rdx - 1]  ; RSI = buffer + (len - 1), budujemy od prawej do lewej
    mov byte [rsi], 0 ; [outbuf] -> [?, ?, ..., ?, 0]

    test rax, rax
    jne .get_digits

    dec rsi
    mov byte [rsi], '0'; [outbuf] -> [?, ?, ..., '0', 0]
    jmp .possible_minus

.get_digits:
    mov rcx, 10

.loop:
    dec rsi
    xor rdx, rdx
    div rcx ; rax = rax/10, rdx = rax%10

    add dl, '0' ; konwertujemy reszte do ASCII
    mov [rsi], dl

    test rax, rax ; dzielimy dopoki rax sie nie wyzeruje
    jnz .loop

.possible_minus:
    test r8, r8 ; jesli oryginalna liczba byla dodatnia, wychodzimy
    jz .exit

    dec rsi ; jesli byla ujemna, idziemy jeszcze o krok w lewo zeby dodac minus na poczatku
    mov byte [rsi], '-'

.exit:
    mov rax, rsi ; do rax przekazujemy wskaznik na pierwszy znak napisu
    leave 
    ret 16

MAIN:
    enter 0,0
    mov rax, str_to_int_prompt 
    call println_string

    mov rax, lbl1
    call print_string
    mov rax, s1
    call str_to_int
    call println_int

    mov rax, lbl2
    call print_string
    mov rax, s2
    call str_to_int
    call println_int

    mov rax, lbl3
    call print_string
    mov rax, s3
    call str_to_int
    call println_int

    call print_nl
    mov rax, int_to_str_prompt
    call println_string

    mov rax, lbl4
    call print_string
    mov rdi, 0
    mov rsi, outbuf
    mov rdx, 32
    call int_to_str        
    call println_string

    mov rax, lbl5
    call print_string
    mov rdi, 7
    mov rsi, outbuf
    mov rdx, 32
    call int_to_str
    call println_string

    mov rax, lbl6
    call print_string
    mov rdi, -901
    mov rsi, outbuf
    mov rdx, 32
    call int_to_str
    call println_string

exit:
    mov rax, 60
    xor rdi, rdi
    syscall
