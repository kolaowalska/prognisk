#include <stdio.h>

double oblicz(long double x, float *tab, unsigned n);
// return (((((tab[0]+x)*tab[1]+x)* ... +x)*tab[n-1]+x)

int main(){
    float t[] = { 1.0, 2.0, -3.0, 4.0, 5.0, 7.0 };
    printf("%f\n", oblicz( 0.0, t, 6));
    printf("%f\n", oblicz( 1.0, t, 6));
    printf("%f\n", oblicz( 3.0, t, 6));
    printf("%f\n", oblicz( 3.0, t, 4));
    printf("%f\n", oblicz( 3.0, t, 1));
    return 0;
}
/* Spodziewane wyjście:
-840.000000
-1917.000000
-4071.000000
-117.000000
4.000000
*/