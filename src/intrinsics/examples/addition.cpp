#include <x86intrin.h>
#include <cstdio>
using namespace std;

int main(){
    __m128d x = {1., 2.}, // __m128d jest tablicą d double'ów
            y = {5., 7.};

    __m128d result = _mm_add_pd(x, y); // ładujemy i dodajemy wektorowo 2 double

    double z[2] = {2};
    _mm_storeu_pd(z, result); // zapisujemy wynik w pamięci

    printf("[%f, %f]\n", z[0], z[1]);
    return 0;gc
}
