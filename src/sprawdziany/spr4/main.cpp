#include <stdio.h>
#include <stdlib.h>

/*
Zaimplementuj w asemblerze 64-bitowym funkcję języka C o nagłówku

void oblicz(int n, double x, double * a, dlouble *w)

gdzie:
    n liczba elementów wynikowych (n jest podzielne przez 2),
    x liczba zmiennoprzecinkowa,
    a jest wskaźnikiem na tablicę o rozmiarze n+1,
    wynik jest wskaźnikiem na tablicę wynikową rozmiaru n.

Dla każdego elementu tablicy w[i] należy wyliczyć następujące wyrażenie

  w[i] =  (a[i]*x - a[i+1]*2);

Obliczenia należy przeprowadzić wektorowo na jednostce SSE.

*/

// Oblicza wektorowo:		 w[i] =  (a[i]*x - a[i+1]*2);
void oblicz(int n, double x, double * a, double *w);

void wypisz(int n, double * w){
	for(int i=0; i<n; i++)
		printf("%f ", w[i]);
	printf("\n");
}
int main(){
    const int n = 8;
    double a[2*n] = {1, 2, 3, -4, 5, 6, 7, 8, 2, 5};
    double w[n];
    oblicz(n, 1.0, a, w);
    wypisz(n, w);
    oblicz(n, 2.0, a, w);
    wypisz(n, w);
    oblicz(n, -2.0, a, w);
    wypisz(n, w);
    return 0;

    }
    /* Spodziewane wyjście:
-3.000000 -4.000000 11.000000 -14.000000 -7.000000 -8.000000 -9.000000 4.000000 
-2.000000 -2.000000 14.000000 -18.000000 -2.000000 -2.000000 -2.000000 12.000000 
-6.000000 -10.000000 2.000000 -2.000000 -22.000000 -26.000000 -30.000000 -20.000000 
*/
