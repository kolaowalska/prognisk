bits 32

section .text
    global multiply

; extern "C" void multiply(float A[dim][dim], float B[dim][dim], float C[dim][dim]);
multiply:
    push ebp
    mov ebp, esp
    push ebx
    push esi
    push edi

    mov esi, [ebp + 8] ; A_row
    mov ecx, [ebp + 16] ; C_row

    xor ebx, ebx ; iterator i = 0, ..., 255

.loop_i:
    ; dla kazdego i musimy przejsc przez cale B
    mov edi, [ebp + 12] ; B_row

    ; pierwsza iteracja - inicjalizacja C (k = 0, ..., 3)
    ; ladowanie i broadcast czterech skalarow z A: A[i][0], ..., A[i][3]

    movss xmm0, [esi] ; xmm0 = A[i][0]
    shufps xmm0, xmm0, 0

    movss xmm1, [esi + 4] ; xmm1 = A[i][1]
    shufps xmm1, xmm1, 0

    movss xmm2, [esi + 8] ; xmm2 = A[i][2]
    shufps xmm2, xmm2, 0

    movss xmm3, [esi + 12] ; xmm3 = A[i][3]
    shufps xmm3, xmm3, 0

    ; mov edx, edi ; edx - wskaznik na wiersz B[0]
    ; offsets: +0, +1024, +2048, +3072

    ; push ecx ; C_row_start
    xor eax, eax ; iterator j

.j_init:
    ; C[j] = A0 * B0[j] + A1 * B1[j] + A2 * B2[j] + A3 * B3[j]

    movups xmm4, [edi + eax] ; ladujemy B[0][j, ..., j + 3]
    mulps xmm4, xmm0 ; * A[i][0]

    movups xmm5, [edi + eax + 1024] ; ladujemy B[1][j, ..., j + 3]
    mulps xmm5, xmm1
    addps xmm4, xmm5

    movups xmm5, [edi + eax + 2048] ; ladujemy B[2][j, ..., j + 3]
    mulps xmm5, xmm2
    addps xmm4, xmm5

    movups xmm5, [edi + eax + 3072] ; ladujemy B[3][j, ..., j + 3]
    mulps xmm5, xmm3
    addps xmm4, xmm5

    ; zapisujemy wynik do C
    movups [ecx + eax], xmm4

    ; add eax, 4 ; j += 4
    ; cmp eax, 256
    add eax, 16
    cmp eax, 1024
    jl .j_init

    ; pop ecx ; przywracamy C_row_start

    ; ; kolejna iteracja - accumulate C (k = 4, ..., 255)
    ; push edi
    add edi, 4096 ; przesuwamy wskaznik B na czwarty wiersz (4 * 1024)

    mov edx, 4 ; iterator k

.loop_k:
    ; ladowanie i broadcast czterech skalarow z A: A[i][k], ..., A[i][k + 3]
    ; esi - wskaznik na A[i][0], chcemy A[i][k] -> [esi + k * 4]

    movss xmm0, [esi + edx * 4]
    shufps xmm0, xmm0, 0

    movss xmm1, [esi + edx * 4 + 4]
    shufps xmm1, xmm1, 0

    movss xmm2, [esi + edx * 4 + 8]
    shufps xmm2, xmm2, 0

    movss xmm3, [esi + edx * 4 + 12]
    shufps xmm3, xmm3, 0

    ; push ecx ; zapisujemy C_row
    xor eax, eax ; j = 0

.loop_j:
    ; ladujemy obecna wartosc C
    movups xmm4, [ecx + eax]

    ; dodajemy A0 * B_row0
    movups xmm5, [edi + eax]
    mulps xmm5, xmm0
    addps xmm4, xmm5

    ; dodajemy A1 * B_row1
    movups xmm5, [edi + eax + 1024]
    mulps xmm5, xmm1
    addps xmm4, xmm5

    ; dodajemy A2 * B_row2
    movups xmm5, [edi + eax + 2048]
    mulps xmm5, xmm2
    addps xmm4, xmm5

    ; dodajemy A3 * B_row3
    movups xmm5, [edi + eax + 3072]
    mulps xmm5, xmm3
    addps xmm4, xmm5

    movups [ecx + eax], xmm4 ; zapisujemy C

    ; add eax, 4
    ; cmp eax, 256
    add eax, 16
    cmp eax, 1024
    jl .loop_j

    ; pop ecx ; przywracamy C_row

    add edi, 4096 ; przesuwamy wskaznik B o 4 wiersze czyli 4096 bajtow
    add edx, 4 ; k += 4
    cmp edx, 256
    jl .loop_k

    ; pop edi ; przywracamy wskaznik na poczatek macierzy B

    add esi, 1024 ; przesuwamy sie na nastepny wiersz A
    add ecx, 1024 ; przesuwamy sie na nastepny rzad C

    inc ebx ; ++i
    cmp ebx, 256
    jl .loop_i

    pop edi
    pop esi
    pop ebx
    ; mov esp, ebp
    pop ebp
    ret

