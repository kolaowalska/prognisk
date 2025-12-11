#include <iostream>
// Funkcje z zadania 2
// kopiuje n liczb typu int z zrodla do celu
void kopiuj(unsigned int * cel, unsigned int * zrodlo, unsigned int n);
// zeruje tablice liczb typu int o rozmiarze n
void zeruj(unsigned int * tablica, unsigned int n);

class BigInt{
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

  // do zaimplementowania w zadaniu 3
  int dodaj(unsigned int n);
  int pomnoz(unsigned int n);
  unsigned int podzielZReszta(unsigned int n);
  BigInt & operator=(const char * liczba);
  friend std::ostream & operator << (std::ostream & str, const BigInt & x);

  // do zaimplementowania w zadaniu 4
  friend BigInt operator+(const BigInt &a, const BigInt &b);
  friend BigInt operator-(const BigInt &a, const BigInt &b);
};

int BigInt::dodaj(unsigned int n) {
  return 0;
}

int BigInt::pomnoz(unsigned int n) {
  return 0;
}

unsigned int BigInt::podzielZReszta(unsigned int n) {
  return 0;
}

int main() {
  BigInt bigint = BigInt(2);
  bigint.dodaj(2);

  std::cout << "offset of uint rozmiar = " << offsetof(BigInt, rozmiar) << std::endl;
  std::cout << "offset of uint* dane = " << offsetof(BigInt, dane) << std::endl;

  return 0;
}
