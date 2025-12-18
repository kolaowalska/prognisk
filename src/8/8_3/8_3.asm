; zadanie 2:
global _Z6kopiujPjS_j, _Z5zerujPjj
; zadanie 3:
global _ZN6BigInt5dodajEj, _ZN6BigInt6pomnozEj, _ZN6BigInt14podzielZResztaEj
; zadanie 4:
global  _ZplRK6BigIntS1_, _ZmiRK6BigIntS1_
extern _ZN6BigIntC1Ej
; ================= kopiuj ================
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

; ================= operator+ =================
; friend BigInt operator+(const BigInt &a, const BigInt &b)
_ZplRK6BigIntS1_:
; rdi - &c
; rsi - BigInt& a
; rdx - BigInt& b

    push rbx
    push r12
    push r13
    push r14
    push r15

    mov r8d, [rsi] ; r8d = a.size()
    mov r9d, [rdx] ; r9d = b.size()

    cmp r8d, r9d ; sprawdczamy czy a.size() > b.size()
    jge .larger_a

    mov r12, rdx ; r12 = b (wieksze)
    mov r13, rsi ; r13 = a (mniejsze)
    mov r14d, r9d ; r14d = max_size
    mov r15d, r8d ; r15d = min_size
    jmp .construct

.larger_a:
    mov r12, rsi ; r12 = a (wieksze)
    mov r13, rdx ; r13 = b (mniejsze)
    mov r14d, r8d ; r14d = max_size
    mov r15d, r9d ; r15d = min_size

.construct:
; PZU przezorny zawsze ubezpieczony wiec alokujemy (max_size + 1)

    push rdi ; zapisujemy wskaznik na obiekt wynikowy
    push r12  ; zapisujemy wskaznik na wiekszy BigInt
    push r13 ; zapisujemy wskaznik na mniejszy BigInt
    push r14 ; zapisujemy max_size
    push r15 ; zapisujemy min_size

    lea esi, [r14d + 1]
    call _ZN6BigIntC1Ej ; wywolanie konstruktora

    pop r15
    pop r14
    pop r13
    pop r12
    pop rdi ; przywrocenie wskaznika na obiekt wynikowy

    mov r8, [rdi + 8] ; r8 = c -> dane
    mov r9, [r12 + 8] ; r12 = max(a, b) -> dane
    mov r10, [r13 + 8] ; r10 = min(a, b) -> dane

    xor rcx, rcx ; counter
    xor rax, rax
    clc ; czyscimy carry flag

.add_both:
    cmp ecx, r15d ; if (count >= min_size)
    jge .add_tail ; przetwarzamy nadwyzke z dluzszego obiektu

    mov eax, [r9 + 4 * rcx] ; ladujemy max(a, b)[i]
    adc eax, [r10 + 4 * rcx] ; ladujemy min(a, b)[i] + carry
    mov [r8 + 4 * rcx], eax ; wynik wstawiamy do c[i]

    inc rcx
    jmp .add_both

.add_tail:
    cmp ecx, r14d ; if (count >= max_size)
    jge .add_final_carry

    mov eax, [r9 + 4 * rcx] ; ladujemy max(a, b)[i]
    adc eax, 0 ; dodajemy 0 + carry
    mov [r8 + 4 * rcx], eax ; wynik wstawiamy do c[i]

    inc rcx
    jmp .add_tail

.add_final_carry:
    mov dword [r8 + 4 * rcx], 0 ; czyscimy ostatnia cyfre
    adc dword [r8 + 4 * rcx], 0 ; dodajemy jakies carry jesli wgl istnieje

    mov rax, rdi ; zwracamy wskaznik this

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; ================= operator- =================
; friend BigInt operator-(const BigInt &a, const BigInt &b)
_ZmiRK6BigIntS1_:
; rdi - &c
; rsi - BigInt& a
; rdx - BigInt& b

