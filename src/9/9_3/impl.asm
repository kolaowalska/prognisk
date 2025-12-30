; rdi   float* scaled
; rsi   float* data
; rdx   int N

; r11   row below

section .data
align 16
four_vec: dd 4.0, 4.0, 4.0, 4.0

section .text
global scaleSSE
scaleSSE:
    xor r11, r11

    mov rcx, rdx ; N
    shr rcx, 3   ; loop count = (N/4)/2 = N/8

    shl rdx, 2   ; row offset = N*4

    movups xmm0, [rel four_vec]

.lp:
    mov r11, rsi
    add r11, rdx     ; rsi+N -> move a row down

    movups xmm1, [rsi]      ; xmm1 = i,j: pos. 0-3
    movups xmm2, [rsi+16]   ; xmm2 = i,j: pos. 4-7
    shufps xmm1, xmm2, 0x88 ; xmm1 = i,j: pos. 0,2,4,6 = 2i,2j in OUT

    movups xmm2, [r11]      ; xmm2 = i+1,j: pos. 0-3
    movups xmm3, [r11+16]   ; xmm3 = i+1,j: pos. 4-7
    shufps xmm2, xmm3, 0x88 ; xmm2 = i+1,j: pos. 0,2,4,6 = 2i+1,2j in OUT
    
    addps xmm1, xmm2 ; xmm1 = in(2i,2j)+in(2i+1,2j)

    movups xmm2, [rsi+4]    ; xmm2 = i,j+1: pos. 0-3
    movups xmm3, [rsi+20]   ; xmm3 = i,j+1: pos. 4-7
    shufps xmm2, xmm3, 0x88 ; xmm2 = i,j+1: pos. 0,2,4,6 = 2i,2j+1 in OUT

    addps xmm1, xmm2        ; xmm1 = in(2i,2j)+in(2i+1,2j)+in(2i,2j+1)

    movups xmm2, [r11+4]    ; xmm2 = i+1,j+1: pos. 0-3
    movups xmm3, [r11+20]   ; xmm3 = i+1,j+1: pos. 4-7
    shufps xmm2, xmm3, 0x88 ; xmm2 = i+1,j+1: pos. 0,2,4,6 = 2i+1,2j+1 in OUT

    addps xmm1, xmm2        ; xmm1 = in(2i,2j)+in(2i+1,2j)+in(2i,2j+1)+in(2i+1,2j+1)

    divps xmm1, xmm0        ; xmm1 = (in(2i,2j)+in(2i+1,2j)+in(2i,2j+1)+in(2i+1,2j+1)) / 4

    movups [rdi], xmm1 ; store

    add rsi, 32     ; add offset: 8 fields * 4 bytes per float
    add rdi, 16     ; add offset: 4 fields * 4 bytes per float
    loop .lp

.end:
    ret
