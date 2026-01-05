global minmax

; extern "C" void minmax(int n, int* tab, int* max, int* min)
minmax:
; rdi - n
; rsi - *tab
; rdx - *max
; rcx - *min

    xor rax, rax ; iterator po tablicy

