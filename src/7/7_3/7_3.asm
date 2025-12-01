bits 64

section .text
    global iloczyn

; RDI - n

iloczyn:
    push rbp
    mov rbp, rsp

    test rdi, rdi
    jz .exit

    sub rsp, 16
    xor rbx, rbx
    mov rbx, rdi ; iterator

    push rsi
    add rbx, 1
    cmp rbx, rdi
    jge .exit

    push rdx
    add rbx, 1
    cmp rbx, rdi
    jge .exit

    push rcx
    add rbx, 1
    cmp rbx, rdi
    jge .exit

    push r8
    add rbx, 1
    cmp rbx, rdi
    jge .exit

    push r9
    add rbx, 1
    cmp rbx, rdi
    jge .exit

    xor rax, rax

.loop:
    cmp rbx, rdi
    jge .exit

    pop rdx
    imul rax, rdx

    add rbx, 1
    jmp .loop

.exit
    leave
    ret


