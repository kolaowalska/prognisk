#include <iostream>

extern "C" int iloczyn (int n, ...);

int main() {
    std::cout << iloczyn(4, 1, 2, 3, 4) << "\n";
    std::cout << iloczyn(10, 1, 2, 3, 4, 1, 1, 1, 1, 1, 10) << "\n";
    return 0;
}