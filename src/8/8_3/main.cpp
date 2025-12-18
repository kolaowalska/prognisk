#include <iostream>
#include <climits>
#include <iomanip>
#include <cstring>
#include <algorithm>
#include <vector>

void kopiuj(unsigned int* cel, unsigned int* zrodlo, unsigned int n);
void zeruj(unsigned int* tablica, unsigned int n);

class BigInt {
public: // potrzebne do offsetof
  unsigned int rozmiar;
  unsigned int *dane;

  explicit BigInt(unsigned int rozmiar)
  : rozmiar(rozmiar), dane( new unsigned[rozmiar] ){
    zeruj(dane, rozmiar);
  }

  BigInt(const BigInt & x)
  :  rozmiar(x.rozmiar), dane(new unsigned[x.rozmiar]){
    kopiuj(dane, x.dane, x.rozmiar);
  }

  BigInt & operator=(const BigInt & x) {
    if(rozmiar != x.rozmiar){
      unsigned * tmp = new unsigned[x.rozmiar];
      delete[] dane;
      rozmiar = x.rozmiar;
      dane = tmp;
    }
    kopiuj(dane, x.dane, x.rozmiar);
    return *this;
  }

  ~BigInt(){
    delete[] dane;
  }

  int dodaj(unsigned int n);
  int pomnoz(unsigned int n);
  unsigned int podzielZReszta(unsigned int n);
  BigInt & operator=(const char* liczba) {
    size_t length = std::strlen(liczba);
    unsigned int needed = (length + 9) / 2; // tyle mniej wiecej cyfr na 32-bitowego inta??

    if (rozmiar < needed) { // jesli tablica jest za mala itp itd
      delete[] dane;
      rozmiar = needed;
      dane = new unsigned[rozmiar];
    }

    zeruj(dane, rozmiar);

    while (*liczba != '\0') {
      unsigned int cyfra = *liczba - '0';
      pomnoz(10);
      dodaj(cyfra);
      ++liczba;
    }
    return *this;
  }

  friend std::ostream & operator<<(std::ostream &str, const BigInt &x) {
    bool isZero = true;

    for (unsigned int i = 0; i < x.rozmiar; ++i) {
      if (x.dane[i] != 0) {
        isZero = false;
        break;
      }
    }

    if (isZero) {
      str << "0";
      return str;
    }

    BigInt aux(x);
    std::string out = "";

    while (true) {
      bool isEmpty = true;
      for (unsigned int i = 0; i < aux.rozmiar; ++i) {
        if (aux.dane[i] != 0) {
          isEmpty = false;
          break;
        }
      }
      if (isEmpty) break;
      unsigned int remainder = aux.podzielZReszta(10);
      out += std::to_string(remainder);
    }
    std::reverse(out.begin(), out.end());
    str << out;
    return str;
  }

  friend BigInt operator+(const BigInt &a, const BigInt &b);
  friend BigInt operator-(const BigInt &a, const BigInt &b);
};


int main() {
    BigInt a(10);
    BigInt b(10);
    a = "420";
    b = "69";

    // std::cout << "a: " << a << std::endl;
    // a.dodaj(5);
    // std::cout << "a + 5: " << a << std::endl;
    // a.pomnoz(2);
    // std::cout << "a * 2: " << a << std::endl;
    // a.podzielZReszta(3);
    // std::cout << "a / 3: " << a << std::endl;

    std::cout << "a = " << a << ", b = " << b << std::endl;
    BigInt c = a + b;
    std::cout << "c = a + b = " << c << std::endl;
    // std::cout << "SUBTRACTION OVERLOAD" << std::endl;
    // BigInt d = b - a;

    return 0;
}
