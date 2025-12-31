section .data
align 16
v: dd 4.0, 4.0, 4.0, 4.0

section .text
    global scaleSSE

; void scaleSSE(float *out, float *in, int N)
; rdi - out (rzad N/2 float'ow)
; rsi - in (wskaznik na rzad 2*i)
; rdx - N (szerokosc we float'ach)

scaleSSE:
    mov ecx, edx ; ecx - liczba iteracji
    shr ecx, 3 ; liczba iteracji = N / 8

    lea r8, [rsi + 4 * rdx] ; wskaznik na rzad ponizej
    movaps xmm0, [rel v]

.loop:
    ; rzad na gorze
    movups xmm4, [rsi] ; a = in[0, ..., 3]
    movups xmm5, [rsi + 16] ; b = in[4, ..., 7]

    movaps xmm1, xmm4
    shufps xmm1, xmm5, 0x88 ; parzysta gora: 0, 2, 4, 8
    movaps xmm2, xmm4
    shufps xmm2, xmm5, 0xDD ; nieparzysta gora: 1, 3, 5, 7
    addps xmm1, xmm2 ; gorna suma = (0 + 1), (2 + 3), (4 + 5), (6 + 7)

    ; rzad na dole
    movups  xmm6, [r8] ; a
    movups  xmm7, [r8 + 16] ; b

    movaps  xmm2, xmm6
    shufps  xmm2, xmm7, 0x88 ; parzysty dol
    movaps  xmm3, xmm6
    shufps  xmm3, xmm7, 0xDD ; nieparzysty dol
    addps   xmm2, xmm3 ; dolna suma

    ; calosc
    addps xmm1, xmm2 ; suma 4 pikseli
    divps xmm1, xmm0 ; dzielimy przez 4

    movups [rdi], xmm1 ; zapisujemy wynik

    add rsi, 32 ; +8 float'ow na rzad gorny
    add r8, 32 ; +8 float'ow na rzad dolny
    add rdi, 16 ; +4 float'y do wyniku

    dec ecx
    jnz .loop
    ret



