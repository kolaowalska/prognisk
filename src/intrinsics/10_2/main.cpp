/*
kompilacja:
g++ -march=native main.cpp -o main
*/

#include <stdio.h>
#include <immintrin.h>

void scaleSSE(float *wynik, float *data, int n) {
    __m128 divisor = _mm_set1_ps(0.25f);
    for(int i = 0; i < n / 2; i += 4) {
        float* top = data + (2 * i);
        float* bottom = data + n + (2 * i);

        // ladujemy 8 float'ow z gory i 8 z dolu
        __m128 top_left= _mm_loadu_ps(top); // piksele 0-3
        __m128 top_right = _mm_loadu_ps(top + 4); // piksele 4-7
        __m128 bottom_left = _mm_loadu_ps(bottom); // piksele 0-3
        __m128 bottom_right = _mm_loadu_ps(bottom + 4); // piksele 4-7

        __m128 vertical_left_sum = _mm_add_ps(top_left, bottom_left); // scalanie gora-dol
        __m128 vertical_right_sum = _mm_add_ps(top_right, bottom_right); // scalanie gora-dol

        __m128 horizontal_sum = _mm_hadd_ps(vertical_left_sum, vertical_right_sum); // scalanie lewo-prawo
        __m128 result = _mm_mul_ps(horizontal_sum, divisor);

        _mm_storeu_ps(&wynik[i], result);
    }
}

int main(void) {
    const int N = 400, HL = 1078;
    float data[N][N], wynik[N][N];
    unsigned char header[HL];
    int i, j;

    FILE *strm;
    strm=fopen("circle3.bmp","rb");
    fread(header, 1, HL, strm);  // wczytuje header
    for(i = 0; i < N; i++)             // wczytuje dane bitmapy
        for(j = 0; j < N; j++)         // konwertując piksele na float
            data[i][j] = (float)fgetc(strm);
    fclose(strm);

    // właściwe skalowanie bitmapy wiersz po wierszu
    for(i = 0; i < N/2; i++)
        scaleSSE(wynik[i], data[2 * i], N);

    // Modyfikujemy rozmiar bitmapy w nagłówku
    header[4]=0; header[3]=160; header[2]=118; // rozmiar pliku

    header[18]=200; header[19]=0;  // szerokość bitmapy
    header[22]=200; header[23]=0;  // wysokość bitmapy

    // Zapisuje wynik do pliku
    strm=fopen("wynik3.bmp","wb");
    fwrite(header, 1, HL, strm);

    for(i = 0; i < N/2; i++)
        for(j = 0; j < N/2; j++)    // konwertuje wyniki na skalę szarości
            fputc((unsigned char)wynik[i][j], strm);
    fclose(strm);
}
