// nasm -felf32 4_2.asm -o 4_2.o
// gcc -m32 -no-pie -o main.o -c main.c
// gcc -m32 -no-pie main.o 4_2.o -o 4_2

#include <stdio.h>
int multiply(int n, int * tab);

int main(){
  int tab[] = {1, 2, 3, 4, 5, 6, 7, 8, -9, 10};
  printf("%d\n", multiply(1, tab) );
  printf("%d\n", multiply(2, tab) );
  printf("%d\n", multiply(4, tab) );
  printf("%d\n", multiply(5, tab) );
  printf("%d\n", multiply(7, tab) );
  printf("%d\n", multiply(10, tab) );
  return 0;
}
