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

; ================ BIGINT =================

; [rdi] <- uint rozmiar (4 bajty)
; [rdi + 8] <- uint* dane (8 bajtow, ale przez
; offset znajduje sie na pozycji podzielnej przez 8)

; ================= dodaj =================
_ZN6BigInt5dodajEj:
; rdi - BigInt* (this)
; esi - n

    mov ecx, [rdi]
    test ecx, ecx
    je .overflow

    mov rax, 0
    mov rdx, [rdi + 8]
    add dword [rdx], esi
    jnc .exit

.loop:
    sub rcx, 1
    cmp rcx, 1
    je .last

    add rdx, 4
    add dword [rdx], 1

    jnc .exit
    jmp .loop

.last:
    add dword [rdx + 4], 1
    jnc .exit

.overflow:
    mov rax, 1

.exit:
    ret

; ================= pomnoz =================
_ZN6BigInt6pomnozEj:
; rdi - BigInt* (this)
; esi - n

    mov ecx, [rdi] ; ladujemy rozmiar
    test ecx, ecx ; if (this.size == 0) return 0
    jz .return_zero

    mov r10, [rdi + 8] ; kopia tablicy dane
    xor r8d, r8d ; count
    xor r9d, r9d ; carry

.loop:
    mov eax, [r10 + 4 * r8] ; ladujemy "cyfre" do przetworzenia
    mul esi ; edx:eax = dane[i] * n
    add eax, r9d ; dodajemy carry z poprzedniej iteracji
    adc edx, 0 ; .fikolek

    ; .fikolek:
    ; dodajemy 0 + CF do edx; jesli wczesniej
    ; CF bylo rowne 1, to edx jest inkrementowane

    mov [r10 + 4 * r8], eax ; wpisujemy wynik do obiektu
    mov r9d, edx ; zapisujemy carry dla nastepnej iteracji

    inc r8d ; count++
    cmp r8d, ecx ; if (count != size) continue
    jne .loop

    mov eax, r9d ; zwracamy wynik koncowy
    ret

.return_zero:
    xor eax, eax
    ret

; ================= podziel z reszta =================
_ZN6BigInt14podzielZResztaEj:
; rdi - BigInt* (this)
; esi - n

    mov ecx, [rdi] ; ladujemy rozmiar
    test ecx, ecx ; if (this.size == 0) return 0
    jz .return_zero

    mov r10, [rdi + 8] ; kopia tablicy dane
    test esi, esi ; sprawdzamy czy nie dzielimy przez 0
    jz .return_zero

    dec ecx ; indeks ostatniego elementu

.msb:
    cmp ecx, 0 ; jesli indeks < 0, koniec
    jl .return_zero ; cala liczba jest zerem

    mov eax, [r10 + 4 * rcx] ; ladujemy "cyfre" do przetworzenia
    test eax, eax ; jesli cyfra jest rozna od zero
    jnz .divide ; zaczynamy dzielenia

    dec ecx
    jmp .msb

.divide:
    ; ecx = indeks najwyzszej niezerowej cyfry
    ; r10 = wskaznik na tablice
    ; esi = dzielnik (n)
    xor edx, edx

.loop:
    mov eax, [r10 + 4 * rcx]
    div esi

    mov [r10 + 4 * rcx], eax

    dec ecx
    cmp ecx, 0
    jge .loop

    mov eax, edx
    ret

.return_zero:
    xor eax, eax
    ret
