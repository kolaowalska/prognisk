bits 32

section .text
    global multiply

multiply:
    push ebp
    mov ebp, esp
    push esi
    push edi

    mov ecx, [ebp + 8] ; n
    mov esi, [ebp + 12] ; wskaznik na pierwszy element tablicy
    xor edi, edi ; iterator petli ustawiony poczatkowo na 0
    mov eax, 1 ; iloczyn bazowo = 1

    test ecx, ecx
    jle .exit ; if (n <= 0) return 1

.loop:
    cmp edi, ecx
    jge .exit

    imul dword [esi + edi * 4] ; eax *= tab[i]
    add edi, 1

    jmp .loop

.exit:
    pop edi
    pop esi
    mov esp, ebp
    pop ebp
    ret

