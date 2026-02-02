.PHONY: all
all: uruchom sumuj przetworz

uruchom: uruchom.asm uruchom.cpp
	nasm -felf64 uruchom.asm -o uruchom_a.o
	g++ -no-pie -c uruchom.cpp -o uruchom.o
	g++ -no-pie  uruchom_a.o uruchom.o -o uruchom
	
sumuj: sumuj.asm sumuj.c
	gcc -no-pie -m32 -c sumuj.c -o sumuj_c.o
	nasm -felf sumuj.asm -o sumuj_a.o
	gcc -no-pie -m32 sumuj_c.o sumuj_a.o -o sumuj

przetworz: przetworz.asm przetworz.cpp
	g++ -no-pie -c przetworz.cpp -o przetworz_c.o
	nasm -felf64 przetworz.asm -o przetworz_a.o
	g++ -no-pie przetworz_c.o przetworz_a.o -o przetworz

.PHONY: clean
clean:
	rm -rf *.o uruchom sumuj przetworz
 	
