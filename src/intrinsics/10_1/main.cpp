/*
kompilacja:
g++ -march=native main.cpp max.cpp -o main
*/

#include <cstdlib>
#include <cstdio>
#include <ctime>
#include <immintrin.h>
using namespace std;

extern "C" void max_simd(int n, unsigned int* tab, unsigned int* max);

int main() {
    const int prog = 100000;
    const int rozmiar = 100;
    unsigned int tab[rozmiar];

    // srand(time(0));
    srand(2137); // dla powtarzalności testów

    for(int i=0; i<rozmiar; ++i){
        tab[i] = rand() % prog;
    }

    unsigned int max = 0;
    clock_t start, stop;

    printf("max przepalowane:\n");
    start = clock();

    for(int i=0; i<rozmiar; ++i){
        if(max < tab[i])
            max = tab[i];
    }

    printf("%d\n", max);
    stop = clock();
    printf("\ntime = %f (%d cykli)", (stop - start)*1.0/CLOCKS_PER_SEC, (stop - start));
    printf("\n---------------------------\n");

    max = 0;
    printf("max simd:\n");
    start = clock();
    max_simd(rozmiar, tab, &max);
    printf("%d\n", max);
    stop = clock();
    printf("\ntime = %f (%d cykli)", (stop - start)*1.0/CLOCKS_PER_SEC, (stop - start));
    printf("\n---------------------------\n");

    return 0;
}
