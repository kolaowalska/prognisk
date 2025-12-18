#include <stdio.h>

extern "C" double skladaj(int n, double x, int a);
// f(a + 2, f(a + 1, f(a, x)))

double iloczyn(int a, double x){
  return a * x * x;
}

double iloraz(int a, double x){
  printf(" # %f / %d \n", x, a);
  if(a != 0)
     return x/a;
  else
     return x*x;
}
double helper(int a, int b, int c, int d, int e, int f,
              double x1, double x2, double x3, double x4, double x5, double x6){
  return (((((a*x1+b)*x2+c)*x3+d)*x4+e)*x5+f)*x6;
}
double duza(int a, double x){
return helper(a,a,a,a,a,a,x,x,x,x,x,x);
}


int opcja = 0;

extern "C" double f(int a, double x){
switch(opcja){
case 1: return iloczyn(a,x);
case 2: return iloraz(a,x);

case 3: return duza(a,x);
}
return 0.0;
};

int main(){
opcja = 1;
printf("%f\n", skladaj(1, 2.0, 3));
printf("%f\n", skladaj(2, 2.0, 3));
printf("%f\n", skladaj(3, 2.0, 2));
printf("%f\n", skladaj(4, 1.0, 1));
opcja = 2;
printf("%f\n", skladaj(3, 60.0, 4));
printf("%f\n", skladaj(2, 2.0, 0));
opcja =3;
printf("%f\n", skladaj(1, 1.0, 2));
printf("%f\n", skladaj(1, 2.0, 1));
return 0;
}

/* Spodziewane wyjście:

12.000000
576.000000
147456.000000
576.000000
 # 60.000000 / 4
 # 15.000000 / 5
 # 3.000000 / 6
0.500000
 # 2.000000 / 0
 # 4.000000 / 1
4.000000
12.000000
126.000000

*/