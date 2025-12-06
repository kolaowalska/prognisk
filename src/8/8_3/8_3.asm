;void kopiuj(unsigned int * cel, unsigned int * zrodlo, unsigned int n);
;void zeruj(unsigned int * tablica, unsigned int n);


section .data
    Zeros times 100 dd 0

section .text
global _Z6kopiujPjS_j, _Z5zerujPjj, _ZN6BigInt5dodajEj, _ZN6BigInt6pomnozEj, _ZN6BigInt14podzielZResztaEj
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

; rdi = BigInt* (this)
; esi = n
; [rdi] <- rozmiar (4 + 4 bajty)
; [rdi + 8] <- dane (4 bajty)
; [rdi + 12] <- n
_ZN6BigInt5dodajEj:


.loop:


.overflow:


.exit:



; rdi = BigInt* (this)
; esi = n
_ZN6BigInt6pomnozEj:



; rdi = BigInt* (this)
; esi = n
_ZN6BigInt14podzielZResztaEj:
