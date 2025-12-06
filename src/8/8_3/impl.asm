;void kopiuj(unsigned int * cel, unsigned int * zrodlo, unsigned int n);
;void zeruj(unsigned int * tablica, unsigned int n);

section .data
    Zeros times 100 dd 0

section .text
global _Z6kopiujPjS_j
global _Z5zerujPjj
_Z6kopiujPjS_j:
    cld
    mov rcx, rdx ; n
    rep movsd
    ret

_Z5zerujPjj:
    cld

    ; rdi -> tablica
    mov ecx, esi ; n
    lea rsi, [rel Zeros]
    rep movsd

    ret

