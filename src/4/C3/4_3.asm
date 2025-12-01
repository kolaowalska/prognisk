bits 32

section .text
    global sort

; [ebp + 8] = a, [ebp + 12] = b, [ebp + 16] = c

sort:
    push ebp
    mov ebp, esp

    push ebx
    push esi
    push edi

    mov eax, [ebp + 8] ; eax = *a
    mov ebx, [ebp + 12] ; ebx = *b
    mov ecx, [ebp + 16] ; ecx = *c

    ; if (*a < *b) swap(*a, *b)
    mov edx, [eax] ; edx = *a
    cmp edx, [ebx]
    jge .a_le_b

    mov esi, [ebx] ; esi = *b
    mov [eax], esi ; *a = *b
    mov [ebx], edx ; *b = poprzednie *a

.a_le_b:
    ; if (*a < *c) swap(*a, *c)
    mov edx, [eax] ; edx = *a
    cmp edx, [ecx]
    jge .a_le_c

    mov esi, [ecx] ; esi = *c
    mov [eax], esi ; *a = *c
    mov [ecx], edx ; *c = poprzednie *a

.a_le_c:
    ; if (*b < *c) swap(*b, *c)
    mov edx, [ebx] ; edx = *b
    cmp edx, [ecx]
    jge .exit

    mov esi, [ecx] ; esi = *c
    mov [ebx], esi ; *b = *c
    mov [ecx], edx ; *c = poprzednie *b

.exit:
    pop edi
    pop esi
    pop ebx
    pop ebp
    ret

