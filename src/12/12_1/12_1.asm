default rel
global zmien

section .data
    vtable:
        dq 0
        dq function

section .text

zmien:
    ; rdi - *A

    lea rax, [vtable + 8] ; ladujemy adres nowego vtable

    mov rdx, [rdi] ; ladujemy stary vptr z obiektu
    mov rcx, [rdx - 8] ; ladujemy stare rtti z [old_vptr - 8]
    mov [vtable], rcx ; zapisujemy rtti w nowym vtable z offsetem 0

    mov [rdi], rax ; podmieniamy wskaznik na vtable
    ret

function:
    ; rdi - *A
    ; rsi - n

    mov eax, esi ; ladujemy n
    imul eax, eax, 3 ; n *= 3
    ret
