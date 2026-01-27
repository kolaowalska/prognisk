section .text
global obliczSSE

; void obliczSSE(float *wynik, float *a, float *b, float x, int n);

obliczSSE:
; [ebp + 4] -> int* wynik
; [ebp + 8] -> float* a
; [ebp + 12] -> float* b
; [ebp + 16] -> float x
; [ebp + 20] -> int n

    sub esp, 12
    mov [esp], edi
    mov [esp + 4], esi
    mov [esp + 8], ebx

    mov edi, [esp + 16] ; wynik
    mov esi, [esp + 20] ; a
    mov edx, [esp + 24] ; b
    mov eax, [esp + 32] ; n

    xor ecx, ecx ; iterator

    vbroadcastss xmm4, [esp + 28] ; broadcast x
    vbroadcastsd ymm4, xmm4

%macro process_block 1
    vmovups %1mm0, [esi + 4 * ecx] ; %1mm0 = a
    vmovups %1mm1, [edx + 4 * ecx] ; %1mm1 = b

    ; %1mm2 = b * x * x
    vmulps %1mm2, %1mm1, %1mm4
    vmulps %1mm2, %1mm4

    ; %1mm3 = (b - a)
    vsubps %1mm3, %1mm1, %1mm0

    ; lt mask
    ; %1mm5 = a / (b - a) * x
    vdivps %1mm5, %1mm0, %1mm3
    vmulps %1mm5, %1mm4
    vaddps %1mm5, %1mm2

    ; %1mm3 = a - b
    vsubps %1mm3, %1mm0, %1mm1

    ; gt mask
    ; %1mm6 = b / (a - b) * x
    vdivps %1mm6, %1mm1, %1mm3
    vmulps %1mm6, %1mm4
    vaddps %1mm6, %1mm2

    ; eq mask
    ; ymm7 = x + b * x * x
    vaddps %1mm7, %1mm4, %1mm2

    vcmpeqps %1mm2, %1mm0, %1mm1 ; eq mask
    vcmpgtps %1mm3, %1mm0, %1mm1 ; gt mask
    vcmpltps %1mm1, %1mm0, %1mm1 ; lt mask

    vpmaskmovd [edi + 4 * ecx], %1mm2, %1mm7
    vpmaskmovd [edi + 4 * ecx], %1mm3, %1mm6
    vpmaskmovd [edi + 4 * ecx], %1mm1, %1mm5

%endmacro

.loop:
    process_block y

    add ecx, 8
    lea ebx, [ecx + 8]
    cmp ebx, eax
    jle .loop

.tail:
    cmp ecx, eax
    jge .exit

    process_block x

.exit:
    mov edi, [esp]
    mov esi, [esp + 4]
    mov ebx, [esp + 8]
    add esp, 12
    ret