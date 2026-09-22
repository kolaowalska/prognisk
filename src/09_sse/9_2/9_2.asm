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

    xor r9, r9 ; licznik

.loop:
    cmp r9, r8
    jge .exit

    mov r10, rsi ; ladujemy data
    add r10, r9 ; dodajemy offset

    mov r11, r10 ; rzad ponizej
    add r11, r8
    mov r12, r10 ; rzad powyzej
    sub r12, r8

   ; harcowanie w pionie: (data[i + 1][j] - data[i - 1][j])^2
    movups xmm1, [r11]
    movups xmm2, [r12]
    subps  xmm1, xmm2
    mulps  xmm1, xmm1

    ; harcowanie w poziomie: (data[i][j + 1] - data[i][j - 1])^2
    movups xmm2, [r10 + 4]
    movups xmm3, [r10 - 4]
    subps  xmm2, xmm3
    mulps  xmm2, xmm2

    addps xmm1, xmm2 ; suma kwadratow
    sqrtps xmm1, xmm1 ; pierwiastek
    mulps xmm1, xmm0 ; mnozenie przez skalar

    movups [rdi + r9], xmm1 ; zapisujemy pod odpowiedni adres

    add r9, 16
    jmp .loop

.exit:
    ret

