%define a qword [ebp + 8]
%define b qword [ebp + 16]
%define c qword [ebp + 24]
%define d qword [ebp + 32]
%define x qword [ebp + 40]

segment .text
    global evaluate

evaluate:
    push ebp
    mov ebp, esp
    ; sub esp, 8

    fld x
    fld x
    fld x
    fld a
    fmulp st1
    fmulp st1
    fmulp st1 ; stack: ax^3

    fld x
    fld x
    fld b ; stack: b, x, x, ax^3
    fmulp st1 ; stack: bx, x, ax^3
    fmulp st1 ; stack: bx^2, ax^3
    faddp st1 ; stack: ax^3 + bx^2

    fld x
    fld c
    fmulp st1 ; stack: cx, ax^3 + bx^2
    faddp st1 ; stack: ax^3 + bx^2 + cx

    fld d
    faddp st1 ; stack: ax^3 + bx^2 + cx + d

    mov esp, ebp
    pop ebp
    ret