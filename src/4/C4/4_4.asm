BITS 32

section .text
    global minmax

minmax:
    push ebp
    mov ebp, esp
    push ebx
    push esi
    push edi

    mov edi, [ebp + 8] ; adres zwrocenia zmiennych
    mov ecx, [ebp + 12] ; N
    mov esi, ebp
    add esi, 16 ; iterator petli po argumentach

    mov eax, [esi]
    mov ebx, eax ; min
    mov edx, eax ; max

.loop:
    dec ecx
    jz .end

    add esi, 4
    mov eax, [esi]

    cmp eax, ebx
    jl .update_min

    cmp eax, edx
    jg .update_max

    jmp .loop

.update_min:
    mov ebx, eax
    jmp .loop

.update_max:
    mov edx, eax
    jmp .loop

.end:
    mov [edi], ebx
    mov [edi + 4], edx

    pop edi
    pop esi
    pop ebx
    pop ebp
    ret
