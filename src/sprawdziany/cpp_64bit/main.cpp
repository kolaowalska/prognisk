#include <stdio.h>

/*
Zaimplementuj w asemblerze 64-bitowym funkcję języka C++ o nagłówku
    double najwieksza(double x, int n, int * a, double (*fun)(double, int));
gdzie a jest wskaźnikiem na tablicę o rozmiarze n.
Dla każdego elementu tablicy a[i] należy wywołać funkcję fun z argumentami
    fun(x, a[i])
oraz zwrócić największą z tak otrzymanych wartości.
*/

double najwieksza(double x, int n, int * a, double (*fun)(double, int));

double iloczyn(double x, int a){
  return a * x * x;
}

double helper(double x1, double x2, double x3, double x4, double x5, double x6, double x7,
              int a1, int a2, int a3, int a4, int a5, int a6, int a7){
	return a1*x1-a2*x2+a3*x3-a4*x4+a5*x5-a6*x6+a7*x7;
}
double duza(double x, int a){
	return helper(x,x,x,x,x,x,x,a,a,a,a,a,a,a);
}

double iloraz( double x, int a){
  printf(" > %f / %d \n", x, a);
  if(a != 0)
     return x/a;
  else
     return x*x;
}

int main(){
	int a[] = {1, 2, 3, 4, -5, 6, 7};
	printf("%f\n", najwieksza(2.0,  7, a, iloczyn));
	printf("%f\n", najwieksza(2.0,  1, a, iloczyn));
	printf("%f\n", najwieksza(2.0,  2, a, iloczyn));
	printf("%f\n", najwieksza(-4.0,  7, a, duza));
	printf("%f\n", najwieksza(4.0,  3, a, iloraz));
    return 0;
}
/* spodziewane wyjście:

28.000000
4.000000
8.000000
20.000000
 > 4.000000 / 1
 > 4.000000 / 2
 > 4.000000 / 3
4.000000
*/