%define a qword [ebp + 8]
%define b qword [ebp + 16]
%define c qword [ebp + 24]
%define r1 dword [ebp + 32]
%define r2 dword [ebp + 36]
%define delta qword [ebp - 8]
%define one_over_2a qword [ebp - 16]

segment .data
    negative_four dw -4

segment .text
    global quadratic

quadratic:
    push ebp
    mov ebp, esp
    sub esp, 16
    push ebx

    fild word [negative_four]
    fld a
    fld c
    fmulp st1
    fmulp st1
    fld b
    fld b
    fmulp st1
    faddp st1
    ftst
    fstsw ax
    sahf

    jb no_real_solutions
    fsqrt
    fstp delta
    fld1 ; 1.0
    fld a
    fld a ; a, a, 1.0
    faddp st1 ; 2a, 1.0
    fdivp st1 ; 1/2a
    fst one_over_2a
    fld b ; b, 1/2a
    fld delta ; delta, b, 1/2a
    fsubrp st1
    fmulp st1

    mov ebx, r1
    fstp qword [ebx]

    fld b
    fld delta



no_real_solutions:
    mov eax, 0

quit:
    pop ebx
    mov esp, ebp
    pop ebp
    ret






