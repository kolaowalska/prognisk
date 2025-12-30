; GRAD(i,j)= scale * sqrt((DATA(i+1,j)-DATA(i-1,j))^2+(DATA(i,j+1)-DATA(i,j-1))^2)
; extern "C" void gradientSSE(float *grad, float * data, int N, float scale);
; grad[i] = scale * sqrt( (data[i+1] - data[i-1])^2 + (data[i+N] - data[i-N])^2)
; dla i=0,1,...,N-2
; rdi grad
; rsi data
; rdx N
; xmm0 scale

; r8    N
; r9    offset
; r10   current pixel
; r11   row below
; r12   row above
section .text
global gradientSSE
gradientSSE:
    shufps xmm0, xmm0, 0x00     ; broadcast scalar

    mov r8, rdx
    shl r8, 2                   ; r8 = N*4
    mov r9, 0

.lp:
    cmp r9, r8 ; check if row ended; doesnt work for N undivisble by 16
    jge .end

    mov r10, rsi    ; load data
    add r10, r9     ; add offset

    mov r11, r10
    add r11, r8     ; move a row down

    mov r12, r10
    sub r12, r8     ; move a row up

    ; vertical difference
    movups xmm1, [r11] ; data[i+1][j]
    movups xmm2, [r12] ; data[i-1][j]
    subps  xmm1, xmm2  ; (data[i+1][j]-data[i-1][j])
    mulps  xmm1, xmm1  ; (data[i+1][j]-data[i-1][j])^2

    ; horizontal difference
    movups xmm2, [r10+4]    ; data[i][j+1]
    movups xmm3, [r10-4]    ; data[i][j-1]
    subps  xmm2, xmm3       ; (data[i][j+1]-data[i][j-1])
    mulps  xmm2, xmm2       ; (data[i][j+1]-data[i][j-1])^2

    addps xmm1, xmm2        ; (data[i+1][j]-data[i-1][j])^2 + (data[i][j+1]-data[i][j-1])^2
    sqrtps xmm1, xmm1       ; sqrt(ans)
    mulps xmm1, xmm0        ; scale * ans

    ; store
    movups [rdi + r9], xmm1

    add r9, 16                  ; next 4 floats
    jmp .lp

.end:
    ret

