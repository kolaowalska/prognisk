/*
g++ -m32 -c main.cpp -o main.o
nasm -f elf32 5_2.asm -o 5_2.o
g++ -m32 main.o 5_2.o -o pp
./pp
*/

#include <iostream>

extern "C" void prostopadloscian(float a, float b, float c, float *objetosc, float *pole);

int main() {
    float a = 2.0f, b = 3.0f, c = 4.0f;
    float V, S;

    prostopadloscian(a, b, c, &V, &S);

    std::cout << "V = " << V << "\n";
    std::cout << "S = " << S << "\n";

    return 0;
}
