section .text
    global minmax

; extern "C" void minmax(int n, int* tab, int* max, int* min)
minmax:
; rdi - n
; rsi - *tab
; rdx - *max
; rcx - *min

    test edi, edi
    jle .exit

    mov r8, rdx ; r8 = *max
    mov r9, rcx ; r9 = *min

    cmp edi, 4
    jl .small

    ; inicjalizacja wektorow pierwszymi czterema int'ami
    movdqu xmm0, [rsi] ; xmm0 = vmin
    movdqa xmm1, xmm0 ; xmm1 = vmax
    add rsi, 16
    sub edi, 4

    ; 16 int'ow na iteracje
    cmp edi, 16
    jl .loop_check

align 16
.loop16:
    movdqu xmm2, [rsi]
    movdqu xmm3, [rsi + 16]
    movdqu xmm4, [rsi + 32]
    movdqu xmm5, [rsi + 48]

    pminsd xmm0, xmm2
    pmaxsd xmm1, xmm2
    pminsd xmm0, xmm3
    pmaxsd xmm1, xmm3
    pminsd xmm0, xmm4
    pmaxsd xmm1, xmm4
    pminsd xmm0, xmm5
    pmaxsd xmm1, xmm5

    add rsi, 64
    sub edi, 16
    cmp edi, 16
    jae .loop16

.loop_check:
    ; pozostale wektory (4 int'y na iteracje)
    cmp edi, 4
    jl .reduce

align 16
.loop4:
    movdqu xmm2, [rsi]
    pminsd xmm0, xmm2
    pmaxsd xmm1, xmm2
    add rsi, 16
    sub edi, 4
    cmp edi, 4
    jae .loop4

.reduce:
    ; horyzontalnie vmin -> eax
    movdqa xmm2, xmm0
    pshufd xmm3, xmm2, 0xB1 ; [b a d c]
    pminsd xmm2, xmm3 ; [min(a,b) min(a,b) min(c,d) min(c,d)]
    pminsd xmm3, xmm2
    pshufd xmm3, xmm3, 0x0E ; swap
    pminsd xmm2, xmm3
    movd eax, xmm2 ; eax = min

    ; horyzontalnie vmax -> edx
    movdqa xmm2, xmm1
    pshufd xmm3, xmm2, 0xB1
    pmaxsd xmm2, xmm3 ; [max(a,b) max(a,b) max(c,d) max(c,d)]
    movdqa xmm3, xmm2
    pshufd xmm3, xmm3, 0x0E
    pmaxsd xmm2, xmm3
    movd edx, xmm2 ; edx = max

    ; pozostale (0, ..., 3)
    test edi, edi
    jz .store

.tail:
    mov r10d, [rsi]
    cmp r10d, eax
    cmovl eax, r10d
    cmp r10d, edx
    cmovg edx, r10d
    add rsi, 4
    dec edi
    jnz .tail

.store:
    mov [r8], edx ; *max = max
    mov [r9], eax ; *min = min
    ret

.small:
    mov eax, [rsi] ; min
    mov edx, eax ; max
    add rsi, 4
    dec edi
    jz .store_rest

.loop:
    mov r10d, [rsi]
    cmp r10d, eax
    cmovl eax, r10d
    cmp r10d, edx
    cmovg edx, r10d
    add rsi, 4
    dec edi
    jnz .loop

.store_rest:
    mov [r8], edx
    mov [r9], eax
    ret

.exit:
    xor eax, eax
    mov [rdx], eax
    mov [rcx], eax
    ret

