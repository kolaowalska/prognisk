.PHONY: all

ASMIO_PROGRAMS = 2_1 2_2 2_3 2_4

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
	rm -f *.o 2_1 2_2 2_3 2_4


