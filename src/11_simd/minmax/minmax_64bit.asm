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

    ; sprawdzenie parzystosci n
    test edi, 1
    jz .n_even

.n_odd:
    ; jesli n nieparzyste, zaczynamy od tab[0]
    mov eax, [rsi] ; min = tab[0]
    mov edx, eax ; max = tab[0]
    add rsi, 4 ; i++
    dec edi ; n--
    jmp .loop_check

.n_even:
    ; jesli n parzyste, inicjalizacja para (tab[0], tab[1])
    mov eax, [rsi] ; a
    mov edx, [rsi + 4] ; b
    add rsi, 8
    sub edi, 2

    cmp eax, edx
    jle .loop_check ; if(a <= b) eax = min, edx = max
    xchg eax, edx ; else swap

.loop_check:
    test edi, edi
    jz .store

align 16
.loop:
    ; wczytujemy pare (tab[i], tab[i + 1]) = (x, y)
    mov r10d, [rsi]
    mov r11d, [rsi + 4]
    add rsi, 8

    ; r10d = max(x, y), r11d = min(x, y)
    cmp r10d, r11d
    mov ecx, r10d ; tmp = x
    cmovl r10d, r11d ; if(x < y) r10 = y
    cmovl r11d, ecx ; if(x < y) r11 = x

    ; global_max = max(global_max, max(x, y))
    cmp r10d, edx
    cmovg edx, r10d

    ; global_min = min(global_min, min(x, y))
    cmp r11d, eax
    cmovl eax, r11d

    sub edi, 2
    jnz .loop

.store:
    mov [r8], edx ; *max = max
    mov [r9], eax ; *min = min
    ret

.exit:
    xor eax, eax
    mov [rdx], eax
    mov [rcx], eax
    ret





