bits 32

%define x0 tword [ebp + 8] ; 12 bajtow
%define a qword [ebp + 20] ; 8 bajtow
%define b dword [ebp + 28] ; 4 bajty
%define n dword [ebp + 32] ; 4 bajty
%define temp tword [ebp - 12]

; long double oblicz(long double x0, double a, float b, int n);

section .text
    global oblicz

oblicz:
    push ebp
    mov ebp, esp
    sub esp, 12

    mov ecx, n
    test ecx, ecx
    jle .return_x0

    fld x0
    fstp temp

.loop:
    test ecx, ecx
    jle .return

    fld a
    fld temp
    fdivp st1, st0
    fadd b
    fstp temp

    sub ecx, 1
    jmp .loop

.return:
    fld temp
    jmp .exit

.return_x0:
    fld x0

.exit:
    mov esp, ebp
    pop ebp
    ret


