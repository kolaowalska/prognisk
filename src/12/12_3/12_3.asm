global sum

sum:
    ; rdi - tablica Node**
    ; rsi - int size
    ; rax - liczba argumentow {0/1/2} / abi vector count
    ; xmm0 - double arg1
    ; xmm1 - double arg2

    ; robimy push na 5 8-bajtowych rejestrach => 40 bajtow
    ; ale musimy zrobic align 16 wiec (40 + 8 bajtow na adres powrotu) => 48 bajtow
    ; dlatego dodajemy 16 i mamy 64 ktore juz jest aligned
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 16

    mov rbx, rdi ; rbx = tab (Node**)
    mov r12, rsi ; r12 = size
    mov r13, rax ; r13 = liczba argumentow

    ; wrzucamy argumenty na stos zeby sie nie zgubily
    movsd [rsp], xmm0 ; double arg1
    movsd [rsp + 8], xmm1 ; double arg2

    ; inicjalizujemy sume
    xorpd xmm0, xmm0 ; czyscimy xmm0
    movq r14, xmm0 ; tu bedziemy trzymac sume

    xor r15, r15

.loop:
    cmp r15, r12 ; if (i >= size) break
    jge .exit

    movsd xmm0, [rsp]
    movsd xmm1, [rsp + 8]

    mov rdi, [rbx + r15 * 8] ; rdi = tab[i]
    mov rax, [rdi] ; rax = *tab[i] = vtable_ptr

    call [rax + r13 * 8] ; wywolujemy funkcje wirtualna, indeks {0/1/2} w r13

    ; wynik z 'call' znajduje sie w rax
    movq xmm1, r14 ; ladujemy sume
    addsd xmm1, xmm0 ; dodajemy wynik
    movq r14, xmm1 ; zapisujemy, r14 = suma + wynik

    inc r15 ; ++i
    jmp .loop

.exit:
    movq xmm0, r14 ; zwracamy

    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret