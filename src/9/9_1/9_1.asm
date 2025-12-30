global diff

; void diff(char *out, char *tab, int n);
diff:
; rdi - *out
; rsi - *tab
; rdx - n

    xor rcx, rcx ; iterator po tablicy

.loop:
    mov rax, rdx
    sub rax, rcx
    cmp rax, 16
    jl .tail

    movups xmm1, [rsi + rcx]
    movups xmm0, [rsi + rcx + 1]
    psubsb xmm0, xmm1

    movups [rdi + rcx], xmm0

    add rcx, 16
    jmp .loop

.tail:
    cmp rcx, rdx
    jge .exit

    movsx ax, byte [rsi + rcx + 1] ; al = tab[i + 1]
    movsx bx, byte [rsi + rcx]
    sub ax, bx

    cmp ax, 127 ; jesli wynik jest za duzy to ustawiamy go na sztywno na krotko z takimi
    jle .check_min

    mov ax, 127
    jmp .write

.check_min:
    cmp ax, -128
    jge .write
    mov ax, -128

.write:
    mov [rdi + rcx], al

    inc rcx
    jmp .tail

.exit:
    ret

