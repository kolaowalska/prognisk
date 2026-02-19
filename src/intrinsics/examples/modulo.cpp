#include <iostream>

int main() {
    int a = 420;
    int b = 2;
    int c;
    c = a % 2;
    std::cout << "c = " << c << "\n";

    return 0;
}



































/*
	mov	eax, DWORD PTR -8[rbp] ; ladujesz 10 do rejesru dla a
	movsxd	rdx, eax ; sign extend nieistotne

	; korzystamy z faktu ze a (mod b) = a - (floor(a/b) * b)
	; a/b mozemy zapisac jako a/(2^N) * (2^N)/b CO OZNACZA ZE a * M >> N
	; gdzie M to MAGICZNA LICZBA tzn 32-bitowy zapis (2^N)/b
	; a N to przesuniecie bitowe w prawo => ultraszybkie skalowanie z powrotem w dol

	imul	rdx, rdx, -1840700269 ; mnozenie przez MAGICZNA LICZBE M
	; w arytmetycze 32-bitowej -1840700269 nam reprezentuje 1/7 tak jakby

	shr	rdx, 32 ; wyluskanie 32 gornych bitow czyli po prostu dzielenie przez 2^32
	; dzieki temu przesunieciu w prawo kompilator bierze sobie tylko gorne 32 bity wyniku
	; mnozenia i w efekcie otrzymuje calkiem dobrze przyblizenie tego dzielenia ktore chcemy

	add	edx, eax ; dodanie z powrotem wartosci wyjsciowej
	mov	ecx, edx ; ECX = 10
	sar	ecx, 2 ; SAR - shift arithmetic right, to konczy przyblizenie podczas dzielenia
	cdq ; upupianie bitu znaku
	sub	ecx, edx ; w rejestrze ECX mamy teraz iloraz (10 / 7) = 1
	mov	edx, ecx ; kopiujemy otrzymany iloraz do rejestru EDX
	sal	edx, 3 ; przesuniecie bitowe w lewo o 3 czyli mnozenie przez 8: 1 * 8 = 8
	sub	edx, ecx ; odejmujemy iloraz jeden raz: 8 - 1 = 7, w rejestrze EDX teraz mamy (a / 7) * 7
	sub	eax, edx ; EAX = 10 - 7 = 3
	mov	DWORD PTR -4[rbp], eax ; przypisujemy otrzymana wartosc zmiennej b

	; instrukcja IDIV czyli integer division (ktorej tu nie uzywamy wcale!) to miedzy 10 a 50 cykli CPU
	; a mnozenie i przesuniecie bitowe jest o wiele lzejsze i zalatwia sprawe w 3-5 takich cykli
	; wiec jest to niesamowicie sprytny sposob na zaimplementowanie operatora modulo

	; a jesli dzielnik jest potega dwojki to juz wgl pokurwiona akcja bo maski bitowe i te sprawy


*/