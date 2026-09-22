bits 32

; (((((tab[0]+x)*tab[1]+x)*... +x)*tab[n-1]+x)

%define x tword [ebp + 8] ; 12 bajtow
%define tab_ptr dword [ebp + 20] ; 4 bajty
%define n dword [ebp + 24] ; 4 bajty
; %define temp qword [ebp - 8] ; 8 bajtow

section .text
    global oblicz

oblicz:
    push ebp
    mov ebp, esp
    ; sub esp, 8

    mov ecx, n
    test ecx, ecx
    jle .exit

    mov eax, tab_ptr

    fld x
    fld1

.loop:
    test ecx, ecx
    jle .exit

    mov eax, tab_ptr
    fmul dword [eax] ; tab is float*, and nasm 2.x will not infer the size

    fld x
    faddp st1

    ; fld temp
    ; fld x
    ; fadd st1
    ; fstp temp

    add tab_ptr, 4
    loop .loop

.return:
    ; fld temp
    jmp .exit

.exit:
    mov esp, ebp
    pop ebp
    ret
