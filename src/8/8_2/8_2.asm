section .text
    global _Z6kopiujPjS_j, _Z5zerujPjj

; void kopiuj(unsigned int* cel, unsigned int* zrodlo, unsigned int n);

_Z6kopiujPjS_j:
; rdi <- cel
; rsi <- zrodlo
; rdx <- n
    cld
    mov ecx, edx ; laduje n do rcx
    rep movsd ; rep powtarza instrukcje rcx razy
    ret

; void zeruj(unsigned int* tablica, unsigned int n);
_Z5zerujPjj:
; rdi <- cel
; rsi <- n
    cld
    mov rax, 0 ; zero do zerowania
    mov rcx, rsi ; laduje n do rcx
    rep stosd
    ret


