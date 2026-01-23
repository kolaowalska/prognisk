 #include <iostream>

 /* Wykorzystując TMP (Template Meta Programming) narysować świąteczne drzewko.
    Zabronione jest korzystanie z pętli, instrukcji warunkowych itp.
    Wymagania:
    1. Podstawowe: Drzewko o wysokości N zbudowane z gwiazdek '*'.
    2. (*)   Dodać korzeń do drzewka (wypisany jako '#' pod spodem).
    3. (**)  Dodać drugi parametr szablonu (bool DRESSED), który jeśli jest true,
             dodaje bombki ('o') co N-ty znak drzewka, licząc ciągiem od samej góry,
             od lewej do prawej.
    4. (***) Dla ujemnej wartości N narysować drzewko odwrócone (szersze u góry),
             zbudowane z pni ('#') i popękanych bombek ('x') pojawiających się
             co |N|-ty znak, licząc od góry. Na samym dole (jako korzeń)
             powinna znaleźć się gwiazdka '*'.
 */

 template<int N>
 struct Abs {
  static const int value = (N < 0) ? -N : N;
 };

 template<int K>
 struct Spaces {
  static void print() {
   std::cout << ' ';
   Spaces<K - 1>::print();
  }
 };

 template<> struct Spaces<0> {
  static void print() {}
 };

 /* N - wyjsciowa liczba
  * I - indeks globalny
  * M - modulo (wysokosc)
  * C - bazowy char
  * D - char dekoracyjny bombkowy
  * B - bool czy ubierac choinke
  */

 template<int N, int I, int M, char C, char D, bool B>
 struct Draw {
  static void print() {
   std::cout << ((B && (I % M == 0)) ? D : C);
   Draw<N - 1, I + 1, M, C, D, B>::print();
  }
 };

 template<int I, int M, char C, char D, bool B>
 struct Draw<0, I, M, C, D, B> {
  static void print() {}
 };

 /* T - reszta z danego rzedu
  * R - obecny rzad
  * H - wysokosc
  * N - wyjsciowa liczba
  * B - bool czy ubierac choinke
  */

 template<int T, int R, int H, int N, bool B>
 struct Layers {
  static void print() {
   const int spaces = (N > 0) ? (H - R) : (R - 1);
   const int chars = (N > 0) ? (2 * R - 1) : (2 * (H - R) + 1);
   const int start = (N > 0) ? ((R - 1) * (R - 1) + 1) : ((R - 1) * (2 * H + 1 - R) + 1);
   const char base = (N > 0) ? '*' : '#';
   const char decorations = (N > 0) ? 'o' : 'x';

   Spaces<spaces>::print();
   Draw<chars, start, H, base, decorations, B>::print();
   std::cout << "\n";
   Layers<T - 1, R + 1, H, N, B>::print();
  }
 };

 template<int R, int H, int N, bool B>
 struct Layers<0, R, H, N, B> {
  static void print() {}
 };


// S - show trunk
template<int H, int N, bool S>
struct Root {
 static void print() {
  const int root_spaces = H - 1;
  const char root_char = (N > 0) ? '#' : '*';
  Spaces<root_spaces>::print();
  std::cout << root_char << "\n";
 }
};

template<int H, int N>
struct Root<H, N, false> {
 static void print() {}
};

 template<int N, bool B = false>
 struct ChristmasTree {
  static void print() {
   const int H = Abs<N>::value;
   Layers<H, 1, H, N, B>::print();
   Root<H, N, B>::print();
  }
 };


 int main() {
     ChristmasTree<5>::print();
     std::cout << "\n";
     std::cout << "\n";
     ChristmasTree<5, true>::print();
  std::cout << "\n";
  std::cout << "\n";
     ChristmasTree<-5, true>::print();
     return 0;
 }

 /* Oczekiwane wyjście dla N=5, wersja podstawowa:
     *

    ***

   *****

  *******

 *********

 */
 /* Oczekiwane wyjście dla N=5:
     *

    ***

   *****

  *******

 *********
     #
 */
 /* Oczekiwane wyjście dla N=5, DRESSED=true:
     *

    ***

   o****

  o****o*

 ***o****o
     #
 */
 /* Oczekiwane wyjście dla N=-5, DRESSED=true:
 ####x####

  x####x#

   ###x#

    ###

     x
     *
 */
