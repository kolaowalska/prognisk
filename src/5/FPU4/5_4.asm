%define a qword [ebp + 8]
%define b qword [ebp + 16]
%define P qword [ebp + 24]
%define Q qword [ebp + 32]
%define x_min qword [ebp + 40]
%define x_max qword [ebp + 48]
%define k dword [ebp + 56]
%define tab dword [ebp + 60]

%define offset qword [ebp - 8]
%define P2pi qword [ebp - 16]
%define Q2pi qword [ebp - 24]
%define x_i qword [ebp - 32]
%define temp qword [ebp - 40]

segment .text
    global tablicuj

tablicuj:
    push ebp
    mov ebp, esp
    sub esp, 40

    mov ecx, k
    cmp ecx, 2
    jl .exit

    ; offset = (x_max - x_min) / (k - 1)
    mov eax, ecx
    sub eax, 1

    ; ST0 = double(k - 1)
    push eax
    fild dword [esp]
    add esp, 4

    ; ST0 = k - 1, ST1 = (x_max - x_min)
    fld x_max ; ST0 = x_max, ST1 = k - 1
    fsub x_min ; ST0 = x_max - x_min, ST1 = k - 1
    fdiv st1

    fstp offset
    fstp st0 ; czyszczenie stosu

    fld P
    fldpi
    fadd st0, st0
    fmulp st1
    fstp P2pi

    fld Q
    fldpi
    fadd st0, st0
    fmulp st1
    fstp Q2pi

    mov edx, tab
    xor eax, eax
    mov ecx, k

; y = a*(sin(P*2*pi*x))^2 + b*(sin(Q*2*pi*x))^2
.loop:
    ; x_i = x_min + i * offset
    push eax
    fild dword [esp] ; ST0 = double(i)
    add esp, 4

    fld offset ; ST0 = offset, ST1 = i
    fmulp st1 ; ST0 = i * offset
    fadd x_min ; ST0 = x_min + i * offset
    fstp x_i

    fld x_i
    fld P2pi
    fmulp st1
    fsin
    fld st0
    fmulp st1, st0
    fld a
    fmulp st1
    fstp temp

    fld x_i
    fld Q2pi
    fmulp st1
    fsin
    fld st0
    fmulp st1, st0
    fld b
    fmulp st1

    fld temp
    faddp st1 ; y

    fstp qword [edx + eax * 8] ; tab[i] = y
    inc eax ; ++i
    loop .loop

.exit:
    mov esp, ebp
    pop ebp
    ret