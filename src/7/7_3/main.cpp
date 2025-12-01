#include <iostream>

extern "C" int iloczyn (int n, ...);

int main() {
    std::cout << "asm:" << iloczyn(4, 1, 2, 3, 4) << "\n";
    std::cout << "odp: " << 24 << "\n";
    std::cout << "asm:" << iloczyn(10, 1, 2, 3, 4, 1, 1, 1, 1, 1, 10) << "\n";
    std::cout << "odp: " << 240 << "\n";
    return 0;
}