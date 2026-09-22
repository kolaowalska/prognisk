#include <immintrin.h>
#include <cstdint>
#include <algorithm>

extern "C" void max_simd(int n, unsigned int* tab, unsigned int* max) {
    if (n <= 0) return;

    int i = 0;

    __m128i max_vector = _mm_loadu_si128((__m128i*)&tab[i]);

    for (; i < n - 4; i += 4) {
        __m128i current = _mm_loadu_si128((__m128i*)&tab[i]);
        max_vector = _mm_max_epu32(current, max_vector);
    }

    int maximums[4];
    _mm_storeu_si128((__m128i*)maximums, max_vector);

    int MAX = maximums[0];

    for (int j = 1; j < 4; ++j) {
        if (maximums[j] > MAX) MAX = maximums[j];
    }

    for (; i < n; ++i) {
        if (maximums[i] > MAX) MAX = maximums[i];
    }

    *max = MAX;
}