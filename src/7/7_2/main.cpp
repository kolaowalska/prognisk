#include <iostream>

extern "C" double wartosc (double a, double b, double x, int n);

int main() {
    int tab[] = {1, 2, 3, 4};
    std::cout << suma(4, tab) << "\n";

    return 0;
}