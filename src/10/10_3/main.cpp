/*
kompilacja:
g++ -march=native main.cpp -o main
*/

#include <iostream>
#include <cmath>
#include <immintrin.h>

using namespace std;
// width powinno dzielic sie przez 4
const int width = 300, height = 168;

void filtr(int imageWidth, int imageHeight, float image[height][width],
           float weight[3][3], float result[height][width]){

    float weight_sum = 0;

    // obliczanie sumy wag
    for (int i = 0; i < 3; ++i) {
        for (int j = 0; j < 3; ++j) {
            weight_sum += weight[i][j];
        }
    }
    // sanity check zeby sie nie wywalilo przy dzieleniu przez 0
    if (weight_sum == 0.0f) weight_sum = 1.0f;

    // y: wiersze, x: kolumny
    for (int y = 0; y < imageHeight; ++y) {
        for (int x = 0; x < imageWidth; ++x) {

            float sum = 0;

            // lecimy trojkami
            for (int i = 0; i < 3; ++i) {
                int ny = y + (i - 1); // indeks sasiadujacego wiersza

                // boundary check
                if (ny < 0 || ny >= imageHeight) continue;

                float a = 0; // piksel na lewo
                float b = 0; // piksel srodkowy
                float c = 0; // piksel na prawo

                // ladujemy piksele robiac boundary check dla kolumny x
                if (x - 1 >= 0) {
                    a = image[ny][x - 1];
                }

                if (true) {
                    b = image[ny][x]; // bo x jest zawsze poprawne wewnatrz petli
                }

                if (x + 1 < imageWidth) {
                    c = image[ny][x + 1];
                }

                __m128 pixels = _mm_set_ps(0.0f, c, b, a); // bo _mm_set_ps laduje w odwrotnej kolejnosci
                __m128 weights = _mm_set_ps(0.0f, weight[i][2], weight[i][1], weight[i][0]);

                __m128 res = _mm_mul_ps(pixels, weights); // mnozymy piksele przez wagi

                res = _mm_hadd_ps(res, res); // dodajemy horyzontalnie: [w3, w2, w1, w0] -> [w3 + w2, w1 + w0, ...]
                res = _mm_hadd_ps(res, res); // [sum, sum, ...]

                sum += _mm_cvtss_f32(res); // bierzemy dolne 32 bity skalara i dodajemy do sumy
            }

            sum /= weight_sum; // normalizujemy

            // wymuszamy zeby wynik miescil sie w [0, 255]
            if (sum < 0.0f) sum = 0.0f;
            if (sum > 255.0f) sum = 255.0f;

            result[y][x] = sum;
        }
    }
}

int main(void)
{
    const int headerLength = 122; // 64; //sizeof(BMPHEAD);
    char header[headerLength];
    float data[3][height][width];    // tablica dla każdej składowej koloru
    float result[3][height][width];

    float weight[3][3]= { {0, -2, 0}, { -2, 11, -2}, {0, -2, 0} };

    int i,j,k;
    FILE *file;
    file=fopen("pigeon.bmp","rb");
    if(!file) { std::cerr << " Error opening file !"; exit(1); }
    fread(header, headerLength, 1, file);
    for(i=0;i<height;i++)
        for(j=0;j<width;j++)
           for(k=0; k<3; ++k)
            data[k][i][j]=fgetc(file);
    fclose(file);

    for(i=0;i<3;i++)   // filtrujemy dla każdej składowej osobno
        filtr(width, height, data[i], weight, result[i]);

    file=fopen("result.bmp","wb");
    fwrite(header, headerLength, 1, file);
    for(i=0;i<height;i++)
      for(j=0;j<width;j++)
        for(k=0; k<3; ++k)
          fputc((unsigned char)result[k][i][j],file);
    fclose(file);
}
