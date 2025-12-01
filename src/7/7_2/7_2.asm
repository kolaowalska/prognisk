bits 64
default rel

section .rodata
    one dq 1.0

section .text
    global wartosc

; double wartosc (double a, double b, double x, int n)
; a -> XMM0
; b -> XMM1
; c -> XMM2
; n -> RDI
; RAX - liczba liczb zp umieszczonych w SSE

wartosc:
    push rbp
    mov rbp, rsp
    sub rsp, 16 ; wynik/wyrownanie stosu

    movapd xmm3, xmm0 ; a
    mulsd xmm3, xmm2 ; a * x
    addsd xmm3, xmm1 ; a * x + b

    mov eax, edi
    test eax, eax
    jnz .pow

    movsd xmm0, [rel one]
    jmp .exit

.pow:
    movapd xmm0, xmm3
    cmp eax, 1
    jle .exit

    mov ecx, eax ; iterator
    sub ecx, 1 ; bo pierwsza potega juz jest obliczona

.loop:
    mulsd xmm0, xmm3
    sub ecx, 1
    jnz .loop

.exit:
    leave
    ret