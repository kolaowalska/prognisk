/*
g++ -m32 -c main.cpp -o main.o
nasm -f elf32 5_1.asm -o 5_1.o
g++ -m32 main.o 5_1.o -o main
*/

#include <iostream>

extern "C" double evaluate(double a, double b, double  c, double d, double x);

int main() {
  std::cout << (evaluate(2, 3, 4, 5,  1.)) << "\n";
  std::cout << (evaluate(2, 3, 4, 5, -1.)) << "\n";
  return 0;
}
