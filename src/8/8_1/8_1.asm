global _Z6rotateji, _Z6rotatehi

; unsigned int rotate(unsigned int x, int n = 1);
_Z6rotateji:
; edi <- x
; esi <- n
; eax <- result
    mov ecx, esi ; n -> ecx, cl uzywany przez rol
    and ecx, 0x1f ; n = n & 31 (n mod 32)
    rol edi, cl ; obracamy 32-bitowe x w lewo o cl
    mov eax, edi ; zwracamy wynik w eax
    ret

; unsigned char rotate(unsigned char x, int n = 1);
_Z6rotatehi:
; edi <- x
; esi <- n
; al <- result
    mov eax, 0 ; czyscimy rejestr wyniku
    and edi, 0xff ; maska na dolne 8 bitow

    mov ecx, esi
    and ecx, 0x1f ; n = n & 31 (n mod 32), dla bajtu i tak liczy sie mod 8

    mov edx, edi ; x -> edx
    rol dl, cl ; obroc tylko dolny bajt dl o cl bitow

    mov al, dl ; 8-bitowy wynik do al
    ret
