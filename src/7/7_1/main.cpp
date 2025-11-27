#include <iostream>

extern "C" int suma (int n, int * tab);

int main() {
    int tab[] = {1, 2, 3, 4};
    std::cout << suma(4, tab) << "\n";

    return 0;
}