bits 64

global _Z10najwiekszadiPiPFddiE

; double najwieksza(double x, int n, int* a, double (*fun)(double, int));
_Z10najwiekszadiPiPFddiE:
; xmm0 - double x
; rdi - int n
; rsi - int* a
; rdx - double *(fun)(double, int)
; ! rdx is used for the 3rd integer/pointer argument, regardless of type size

    push rbp
    mov rbp, rsp

    push rbx
    push r12
    push r13
    push r14

    sub rsp, 16 ; miejsce na kopie x i max_value, oba po 8 bajtow

    movsd [rsp + 8], xmm0 ; zapisujemy x na stosie
    mov r12, rdi ; zapisujemy n
    mov r13, rsi ; zapisujemy a
    mov r14, rdx ; zapisujemy fun

    xor rbx, rbx ; iterator

.loop:
    cmp rbx, r12
    jge .exit

    movsd xmm0, [rsp + 8] ; ladujemy x do xmm0
    mov edi, [r13 + 4 * rbx] ; ladujemy a[i] do edi

    call r14 ; wywolujemy funkcje, wynik w xmm0

    cmp rbx, 0 ; sprawdzenie czy to pierwsza iteracja
    je .initialize_max

    maxsd xmm0, [rsp] ; xmm0 = max(xmm0, [rsp])
    movsd [rsp], xmm0 ; zapisujemy nowy max do rsp

    jmp .next

.initialize_max:
    movsd [rsp], xmm0 ; max ustawiamy na pierwszy otrzymany wynik

.next:
    add rbx, 1
    jmp .loop

.exit:
    movsd xmm0, [rsp] ; ladujemy ostatni otrzymany max do xmm0

    add rsp, 16
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret


