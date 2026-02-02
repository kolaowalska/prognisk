.PHONY: all

ASMIO_PROGRAMS = 3_1 3_2 3_3 3_4

all: $(ASMIO_PROGRAMS)

PIE_FLAG = -fpie
#PIE_FLAG = -fno-pie

$(ASMIO_PROGRAMS):%:%.o asmio.o
	gcc ${PIE_FLAG} $^ -o $@

%.o : asmio.inc

%.o : %.asm
	nasm -f elf64 $< -o $@

.PHONY: clean

clean:
	rm -f *.o 3_1 3_2 3_3 3_4


