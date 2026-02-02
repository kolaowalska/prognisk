/*
nasm -felf32 4_3.asm -o 4_3.o
gcc -m32 -no-pie -o main.o -c main.c
gcc -m32 -no-pie main.o 4_3.o -o 4_3
*/

#include <stdio.h>
void sort(int *a, int *b, int *c);

int main(){
    int x=5, y=3, z=4;
    sort(&x, &y, &z);
    printf("%d %d %d \n", x, y, z);

    return 0;
}

