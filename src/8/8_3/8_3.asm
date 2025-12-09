section .text
    global _Z6kopiujPjS_j, _Z5zerujPjj, _ZN6BigInt5dodajEj, _ZN6BigInt6pomnozEj, _ZN6BigInt14podzielZResztaEj

; ================= kopiuj =================
_Z6kopiujPjS_j:
; rdi - cel
; rsi - zrodlo
; rdx - n
    cld
    mov ecx, edx ; laduje n do rcx
    rep movsd ; rep powtarza instrukcje rcx razy
    ret

; ================= zeruj =================
_Z5zerujPjj:
; rdi - cel
; rsi - n
    cld
    mov rax, 0 ; zero do zerowania
    mov rcx, rsi ; laduje n do rcx
    rep stosd
    ret

; ================= dodaj =================
; [rdi] <- rozmiar (4 bajty)
; [rdi + 8] <- dane (8 bajtow, ale przez offset znajduje sie na pozycji podzielnej przez 8)

_ZN6BigInt5dodajEj:
; rdi - BigInt* (this)
; esi - n


.loop:


.overflow:


.exit:

; ================= pomnoz =================
_ZN6BigInt6pomnozEj:
; rdi - BigInt* (this)
; esi - n


; ================= podziel z reszta =================


_ZN6BigInt14podzielZResztaEj:
; rdi - BigInt* (this)
; esi - n
