SUBDIRS = $(wildcard 11_*/)

all:
	@for dir in $(SUBDIRS); do \
		$(MAKE) -C $$dir -f ../Makefile build_internal DIR=$$dir; \
	done

build_internal:
	$(eval TASK_NAME=$(subst /,,$(DIR)))
	g++ -m32 -no-pie -o main.o -c main.cpp
	nasm -felf32 $(TASK_NAME).asm -o $(TASK_NAME).o
	g++ -m32 -no-pie main.o $(TASK_NAME).o -o $(TASK_NAME)

clean:
	@for dir in $(SUBDIRS); do \
		TASK_NAME=$${dir%/}; \
		rm -f $$dir/*.o $$dir/$$TASK_NAME; \
	done

.PHONY: all clean build_internal