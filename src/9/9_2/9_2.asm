global gradientSSE

; extern "C" void gradientSSE(float *grad, float *data, int N, float scale);
; rdi - gradient (destination)
; rsi - data (source)
; rdx - N (width)
; xmm0 - scale


gradientSSE:
    shufps xmm0, xmm0, 0x00 ; z [ 0 | 0 | 0 | scale ] chcemy zrobic [ scale | scale | scale | scale ]

    mov r8, rdx ; offset dla kazdego rzedu
    shl r8, 2 ; r8 = N * 4 bitow w kazdym rzedzie

    mov r11, rdx ; liczba pikseli do przetworzenia
    sub r11, 2 ; r11 = N - 2

    xor r9, r9 ; licznik

.loop:
    mov rax, r11 ; sprawdzenie czy zostaly nam co najmniej 4 piksele do przetworzenia
    sub rax, 4
    cmp r9, rax ; if (i <= (N - 2) - 4)
    jg .exit

    mov r10, r9 ; offset
    shl r10, 2 ; r10 = r9 * 4

    ; harcowanie w pionie: (data[i + 1][j] - data[i - 1][j])
    movups xmm1, [rsi + r10 + r8] ; rzad ponizej
    movups xmm2, [rsi + r10 - r8] ; rzad powyzej
    subps xmm1, xmm2 ; roznica
    mulps xmm1, xmm2 ; roznica^2

    ; harcowanie w poziomie: (data[i][j + 1] - data[i][j - 1])
    movups xmm2, [rsi + r10 + 4] ; kolumna na prawo
    movups xmm3, [rsi + r10 - 4] ; kolumna na lewo
    subps xmm2, xmm3 ; roznica
    mulps xmm2, xmm3 ; roznica^2

    addps xmm1, xmm2 ; suma kwadratow
    sqrtps xmm1, xmm1 ; pierwiastek
    mulps xmm1, xmm0 ; mnozenie przez skalar

    movups [rdi + r10], xmm1

    add r9, 4
    jmp .loop

.exit:
    ret

