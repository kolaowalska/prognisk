#include <stdio.h>

int multiply(int n, int *tab);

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