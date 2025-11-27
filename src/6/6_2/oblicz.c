#include <stdio.h>

long oblicz(short a, int b, long c) {
    int result = 1;
    short i = 0;

    for (i = 0; i < a; ++i) {
        result *= b;
    }

    result = result % 32;
    return c + result;
}

int main() {
    short a;
    int b;
    long c;
    printf("podaj trzy liczby: ");
    scanf("%hd %d %ld", &a, &b, &c);
    printf("wynik: %ld \n", oblicz(a, b, c));
    return 0;
}