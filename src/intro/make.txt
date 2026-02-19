TARGETS = 1_1 1_2 1_3 1_4

.PHONY: all clean

all: $(TARGETS)

%: %.asm
	nasm -felf64 $< -o $@.o
	ld -m elf_x86_64 $@.o -o $@

clean:
	rm -f *.o $(TARGETS) plik.txt