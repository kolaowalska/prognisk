/*
g++ -O3 -march=native -c minmax.cpp -o minmax.o
g++ -O3 main.cpp minmax.o -o main
./main
*/

#include <immintrin.h>
#include <algorithm>

extern "C" void minmax(int n, int* tab, int* max, int* min) {
    if (n <= 0) return;
    int i = 0;

    __m128i maximum = _mm_loadu_si128((__m128i*)&tab[i]);
    __m128i minimum = _mm_loadu_si128((__m128i*)&tab[i]);

    for (; i <= n - 4; i += 4) {
        __m128i current = _mm_loadu_si128((__m128i*)&tab[i]);

        maximum = _mm_max_epi32(current, maximum);
        minimum = _mm_min_epi32(current, minimum);
    }

    int maximums[4], minimums[4];
    _mm_storeu_si128((__m128i*)maximums, maximum);
    _mm_storeu_si128((__m128i*)minimums, minimum);

    int MAX = maximums[0];
    int MIN = minimums[0];

    for (int j = 1; j < 4; ++j) {
        MAX = std::max(MAX, maximums[j]);
        MIN = std::min(MIN, minimums[j]);
    }

    for (; i < n; ++i) {
        MAX = std::max(MAX, tab[i]);
        MIN = std::min(MIN, tab[i]);
    }

    *max = MAX;
    *min = MIN;
}