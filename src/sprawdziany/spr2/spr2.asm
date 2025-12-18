bits 64

global skladaj
extern f

; double skladaj( int n, double x, int a);
skladaj:
; rdi - int n
; xmm0 - double x
; rsi - int a

    push rbp
    mov rbp, rsp

    push rbx
    push r12
    push r13

    sub rsp, 16

    movsd [rsp + 8], xmm0 ; kopia x
    mov r12, rdi ; kopia n
    mov r13, rsi ; kopia a

    mov rdi, r13 ; a do pierwszej iteracji iloczyn(a, x)
    ; movsd rsp, [rsp + 8] ; x do pierwszej iteracji

    xor rbx, rbx ; iterator

.loop:
    cmp rbx, [r12]
    jge .exit

    movsd xmm0, [rsp]

    ; double iloczyn(int a, double x)
    ; edi - a
    ; xmm0 - double x
    call f  ; wynik w xmm0

    movsd [rsp], xmm0
    inc edi ; a++

    inc rbx

    jmp .loop

.exit:
    add rsp, 16

    pop r13
    pop r12
    pop rbx
    ret






