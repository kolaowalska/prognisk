SUBDIRS = $(wildcard 12_*/)

all:
	@for dir in $(SUBDIRS); do \
		$(MAKE) -C $$dir -f ../Makefile build_internal DIR=$$dir; \
	done

build_internal:
	$(eval TARGET=$(subst /,,$(DIR)))
	g++ -no-pie -o main.o -c main.cpp
	nasm -felf64 $(TARGET).asm -o $(TARGET).o
	g++ -no-pie main.o $(TARGET).o -o $(TARGET)

clean:
	@for dir in $(SUBDIRS); do \
		TARGET=$${dir%/}; \
		rm -f $$dir/*.o $$dir/$$TARGET; \
		rm -f $$dir/main; \
	done

.PHONY: all clean build_internal