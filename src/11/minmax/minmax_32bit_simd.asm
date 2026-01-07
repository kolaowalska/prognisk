section .text
    global minmax

; extern "C" void minmax(int n, int* tab, int* max, int* min)
minmax:
; rdi - n
; rsi - *tab
; rdx - *max
; rcx - *min

    push ebp
    mov ebp, esp
    push ebx
    push esi
    push edi

    mov ecx, [ebp + 8] ; n
    mov esi, [ebp + 12] ; tab
    mov ebx, [ebp + 16] ; *max
    mov edi, [ebp + 20] ; *min

    test ecx, ecx
    jle .triv

    cmp ecx, 4
    jl .tail

    ; inicjalizacja wektorow pierwszymi czterema int'ami
    movdqu xmm0, [esi] ; xmm0 = vmin
    movdqa xmm1, xmm0 ; xmm1 = vmax
    add esi, 16
    sub ecx, 4

    ; 16 int'ow na iteracje
    cmp ecx, 16
    jl .loop4_check

align 16
.loop16:
    movdqu xmm2, [esi]
    movdqu xmm3, [esi + 16]
    movdqu xmm4, [esi + 32]
    movdqu xmm5, [esi + 48]

    ; zycie to bajka
    pminsd xmm0, xmm2
    pmaxsd xmm1, xmm2
    pminsd xmm0, xmm3
    pmaxsd xmm1, xmm3
    pminsd xmm0, xmm4
    pmaxsd xmm1, xmm4
    pminsd xmm0, xmm5
    pmaxsd xmm1, xmm5

    add esi, 64
    sub ecx, 16
    cmp ecx, 16
    jae .loop16

.loop4_check:
    cmp ecx, 4
    jl .reduce

align 16
.loop4:
    movdqu xmm2, [esi]
    pminsd xmm0, xmm2
    pmaxsd xmm1, xmm2
    add esi, 16
    sub ecx, 4
    cmp ecx, 4
    jae .loop4

.reduce:
    ; horyzontalnie vmin -> eax
    movdqa xmm2, xmm0
    pshufd xmm3, xmm2, 0xB1 ; [b a d c]
    pminsd xmm2, xmm3 ; [min(a,b) min(a,b) min(c,d) min(c,d)]
    movdqa xmm3, xmm2
    pshufd xmm3, xmm3, 0x0E ; swap polowek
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
    test ecx, ecx
    jz .save

.scalar_remainder:
    mov ebp, [esi]
    cmp ebp, eax
    cmovl eax, ebp
    cmp ebp, edx
    cmovg edx, ebp
    add esi, 4
    dec ecx
    jnz .scalar_remainder

.save:
    mov [ebx], edx ; *max = max
    mov [edi], eax ; *min = min
    jmp .exit

.tail:
    mov eax, [esi] ; min
    mov edx, eax ; max
    add esi, 4
    dec ecx
    jz .store

.loop:
    mov ebp, [esi] ; ryzyk fizyk z tym ebp
    cmp ebp, eax
    cmovl eax, ebp
    cmp ebp, edx
    cmovg edx, ebp
    add esi, 4
    dec ecx
    jnz .loop

.store:
    mov [ebx], edx
    mov [edi], eax
    jmp .exit

.triv:
    xor eax, eax
    mov [ebx], eax
    mov [edi], eax

.exit:
    pop edi
    pop esi
    pop ebx
    pop ebp
    ret
