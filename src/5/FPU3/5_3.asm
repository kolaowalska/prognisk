%define n dword [ebp + 8]
%define x_ptr dword [ebp + 12]
%define y_ptr dword [ebp + 16]

segment .text
    global iloczyn_skalarny

iloczyn_skalarny:
    push ebp
    mov ebp, esp

    mov ecx, n
    mov eax, x_ptr
    mov edx, y_ptr

    fldz ; ladujemy 0.0 do st0
    test ecx, ecx
    jle .exit ; if (n <= 0) return 0

.loop:
    fld tword [eax] ; st0 = x_i
    fld tword [edx] ; st0 = y_i, st1 = x_i, st2 = acc

    fmulp st1
    faddp st1

    ; sizeof(long double) = 12
    add eax, 12 ; ++x
    add edx, 12 ; ++y

    dec ecx
    jnz .loop

.exit:
    mov esp, ebp
    pop ebp
    ret
