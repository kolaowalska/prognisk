#include "emmintrin.h"
#include "xmmintrin.h"
#include <cstdio>

using namespace std;
int main() {
    const int N = 16;
    float x[N] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16};
    float y[N] = {5, 7, 9, 11, 1, 2, 3, 4};
    float z[N];

    for(int i=0; i<16; i+=4){
        __m128 vx = _mm_loadu_ps(x + i),
               vy = _mm_loadu_ps(y + i);
        __m128 vz = _mm_add_ps(vx, vy);
        _mm_storeu_ps(z + i, vz); // zapisujemy wynik w pamięci
    }

    for(int i=0; i<16; i++)
        printf("%f, ", z[i]);
    return 0;
}
