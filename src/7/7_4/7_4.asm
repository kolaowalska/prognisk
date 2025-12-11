; Struct Faktura (16 bajtow):
;   offset 0: int id
;   offset 4: float obrot
;   offset 8: float podatekNaliczony
;   offset 12: float stawkaPodatku

section .data
    msg db "Faktura %d : obrot %f podatek %f", 10, 0

section .text
    global podatek, wypisz
    extern printf
    default rel

; float podatek(Faktura f)
; argumenty:
;   rdi = [ obrot (32-63) | id (0-31) ]
;   xmm0 = [ ... | stawka (32-63) | podatekNaliczony (0-31) ]
; wynik:
;   xmm0 (float)

podatek:
    shr rdi, 32 ; chcemy obrot na pozycji 0-31 w rdi

    ; xmm0 = (obrot - podatekNaliczony) * stawka
    movaps xmm1, xmm0 ; kopia xmm0 do xmm1
    movd xmm0, edi ; xmm0 = [ 0 | 0 | 0 | obrot ]

    ; xmm0 - obrot
    ; xmm1[0] - podatekNaliczony
    subss xmm0, xmm1 ; xmm0 = obrot - podatekNaliczony

    ; broadcast pierwszego elementu na wszystkie pozycje, stawkaPodatku na bitach 32-63 w xmm1
    shufps xmm1, xmm1, 0x55 ; xmm1 = [ stawka | stawka | stawka | stawka ]
    mulss xmm0, xmm1

    ret

; void wypisz(const Faktura& f)
; argumenty:
;   rdi = this
wypisz:
    push rbp
    mov rbp, rsp
    push rbx
    sub rsp, 8 ; wyrownanie stosu do 16 bajtow przed call

    mov rbx, rdi ; wskaznik na obiekt w rdx

    ; pierwsze 8 bajtow (id, obrot) -> rdi
    mov rdi, [rbx]

    ; drugie 8 bajtow (podatekNaliczony, stawka) -> xmm0
    movq xmm0, [rbx + 8]

    call podatek ; wynik (float) w xmm0

    ; przygotowanie do printf
    ; argumenty: rdi(fmt), rsi(id), xmm0(obrot), xmm1(podatek)
    cvtss2sd xmm1, xmm0 ; konwersja float -> double, wynik w 1. argumencie dla wektorow

    movss xmm0, [rbx + 4] ; offset(obrot) = 4
    cvtss2sd xmm0, xmm0 ; konwersja float -> double, wynik w 2. argumencie dla wektorow

    mov esi, [rbx] ; offset(id) = 0

    lea rdi, [msg]
    mov eax, 2 ; bo to liczba argumentow wektorowych

    call printf WRT ..plt ; bez tego krzyczy bardzo

    add rsp, 8
    pop rbx
    mov rsp, rbp
    pop rbp
    ret