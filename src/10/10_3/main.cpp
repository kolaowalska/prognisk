#include <iostream>
#include <cmath>
#include <immintrin.h>

using namespace std;
// width powinien dzielic sie przez 4
const int width = 300, height = 168;

void filtr(int imageWidth, int imageHeight, float image[height][width],
           float weight[3][3], float result[height][width]){

    float weight_sum = 0;
    for (int i = 0; i < 3; ++i) {
        for (int j = 0; j < 3; ++j) {
            weight_sum += weight[i][j];
        }
    }
    // Avoid division by zero
    if (weight_sum == 0.0f) weight_sum = 1.0f;

    // 2. Main Loops: y (rows) then x (cols)
    for (int y = 0; y < imageHeight; ++y) {
        for (int x = 0; x < imageWidth; ++x) {

            float sum = 0;

            // 3. Convolution Loop (3x3)
            for (int i = 0; i < 3; ++i) {
                // Calculate neighbor row index
                int ny = y + (i - 1);

                // Boundary check for Row (Y)
                if (ny < 0 || ny >= imageHeight) {
                    continue; // Treat outside pixels as 0 (skip adding)
                }

                // Prepare pixel values: a (left), b (center), c (right)
                float a = 0, b = 0, c = 0;

                // Load pixels safely with boundary checks for Column (X)
                if (x - 1 >= 0)           a = image[ny][x - 1];
                if (true)                 b = image[ny][x];     // x is always valid in loop
                if (x + 1 < imageWidth)   c = image[ny][x + 1];

                // 4. SIMD Operations
                // Note: _mm_set_ps loads in reverse order: [3, 2, 1, 0]
                // We load [0, c, b, a]
                __m128 pixels = _mm_set_ps(0.0f, c, b, a);
                __m128 weights = _mm_set_ps(0.0f, weight[i][2], weight[i][1], weight[i][0]);

                // Multiply pixels by weights
                __m128 res = _mm_mul_ps(pixels, weights);

                // Horizontal add to sum the components
                // [w3, w2, w1, w0] -> [w3+w2, w1+w0, ...]
                res = _mm_hadd_ps(res, res);
                // [sum, sum, ...]
                res = _mm_hadd_ps(res, res);

                // Extract scalar result and add to accumulator
                sum += _mm_cvtss_f32(res);
            }

            // 5. Normalization & Clamping
            sum /= weight_sum;

            // Clamp result to [0, 255] (saturation)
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
