bits 32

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

    mov ecx, dword [ebp + 8] ; ecx = n
    mov esi, dword [ebp + 12] ; esi = *tab

    test ecx, ecx
    jle .exit

    ; sprawdzenie parzystosci n
    test ecx, 1
    jz .n_even

.n_odd:
    ; jesli n nieparzyste, zaczynamy od tab[0]
    mov eax, dword [esi] ; min = tab[0]
    mov edx, eax ; max = tab[0]
    add esi, 4 ; i++
    dec ecx ; n--
    jmp .loop_check

.n_even:
    ; jesli n parzyste, inicjalizacja para (tab[0], tab[1])
    mov eax, dword [esi] ; a
    mov edx, dword [esi + 4] ; b
    add esi, 8
    sub ecx, 2

    cmp eax, edx
    jle .loop_check ; if(a <= b) eax = min, edx = max
    xchg eax, edx ; else swap

.loop_check:
    test ecx, ecx
    jz .save

; align 16
.loop:
    ; wczytujemy pare (tab[i], tab[i + 1]) = (x, y)
    mov ebx, dword [esi] ; x
    mov edi, dword [esi + 4] ; y
    add esi, 8
    sub ecx, 2

    ; (ebx = min(x, y), edi = max(x, y))
    cmp ebx, edi
    jle .pair_ok
    xchg ebx, edi

.pair_ok:
    ; global_min = min(global_min, min(x, y))
    cmp ebx, eax
    jge .min_ok
    mov eax, ebx

.min_ok:
    ; global_max = max(global_max, max(x, y))
    cmp edi, edx
    jle .max_ok
    mov edx, edi

.max_ok:
    test ecx, ecx,
    jnz .loop

.save:
    mov ebx, dword [ebp + 16] ; *max
    mov dword [ebx], edx ; *max = max

    mov ebx, dword [ebp + 20] ; *min
    mov dword [ebx], eax ; *min = min

.exit:
    pop edi
    pop esi
    pop ebx
    mov esp, ebp
    pop ebp
    ret