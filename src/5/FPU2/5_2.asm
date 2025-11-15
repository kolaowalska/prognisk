%define a dword [ebp + 8]
%define b dword [ebp + 12]
%define c dword [ebp + 16]
%define volume_ptr dword [ebp + 20]
%define surface_area_ptr dword [ebp + 24]

segment .text
    global prostopadloscian

prostopadloscian:
    push ebp
    mov ebp, esp
    push ebx

    fld a
    fld b
    fld c
    fmulp st1
    fmulp st1 ; stack: a * b * c

    mov ebx, volume_ptr
    fstp dword [ebx]

    fld a
    fld b
    fmulp st1 ; stack: a * b
    fld a
    fld c
    fmulp st1 ; stack: a * c, a * b
    faddp st1 ; stack: a * c + a * b
    fld b
    fld c
    fmulp st1 ; stack: b * c, a * c + a * b
    faddp st1 ; stack: b * c + a * c + a * b
    fadd st0, st0

    mov ebx, surface_area_ptr
    fstp dword [ebx]

    pop ebx
    mov esp, ebp
    pop ebp
    ret

