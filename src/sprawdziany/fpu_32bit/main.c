#include <stdio.h>

// TODO: zaimplementować w assemblerze 32-bit
// Zwraca xn, gdzie xn=( a / xi_{n-1} ) + b
long double oblicz( long double x0,  double a, float b, int n);

int main() {
    printf("%Lf\n", oblicz(2., 10., 1., 1));
    printf("%Lf\n", oblicz(2, 512., 0., 10));
    printf("%Lf\n", oblicz(-8, -24., -1., 5));
    printf("%Lf\n", oblicz(3, 128., 32., 7));
    return 0;
}
/* Spodziewane wyjście:
6.000000
2.000000
-0.182663
35.595939
*/