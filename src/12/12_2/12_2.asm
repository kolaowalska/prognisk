extern malloc
global zmien

section .text
default rel

zmien:
; rdi - this

    push rdi
    mov rdi, 40
    call malloc ; zwraca wskaznik do nowej pamieci new_mem w rax
    pop rdi

    mov rcx, [rdi] ; ladujemy stary vtable dla this do rcx
    ; mov rdx, [rcx]

    ; typeinfo
    mov rdx, [rcx - 8] ; old_vtable[-1] (offset -8) -> new_mem[0] (offset +8)
    mov qword [rax + 8], rdx

    ; pierwsza funkcja
    lea rdx, [substitute] ; substitute -> new_mem[1] (offset +16)
    mov qword [rax + 16], rdx

    ; druga funkcja
    mov rdx, [rcx + 8] ; old_vtable[1] (offset +8) -> new_mem[2] (offset +24)
    mov qword [rax + 24], rdx

    ; zapisujemy oryginalny wskaznik w new_mem[3] (offset +32)
    mov rdx, [rcx]
    mov qword [rax + 32], rdx

    lea rcx, [rax + 16] ; przypinamy wskaznik do pierwszej funkcji
    mov [rdi], rcx ; nadpisujemy vpointer obiektu

    ret

substitute:
; rdi - this

    push r15
    mov r15, [rdi] ; ladujemy obecny vtable (czyli nowy fake vtable)

    ; musimy wydobyc oryginalny wskaznik na funkcje
    ; r15 pokazuje na (new_mem + 16), a oryginalna funkcja jest pod (new_mem + 32)
    ; czyli 16 bajtow roznicy
    call [r15 + 16]

    sub rax, 1

    pop r15
    ret

