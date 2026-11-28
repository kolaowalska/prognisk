include mk/config.mk
include mk/rules.mk

CHAPTERS := 01_intro 02_asmio 03_strings 04_c_32bit 05_fpu 06_gdb 07_abi64 \
            08_cpp 09_sse 10_intrinsics 11_simd 12_cpp_objects sprawdziany \
            exam lib

.DEFAULT_GOAL := all

$(foreach t,1_1 1_2 1_3 1_4,$(eval $(call asmprog,$(t),src/01_intro,ld)))
01_intro: 1_1 1_2 1_3 1_4

$(eval $(call asmprog,2_1,src/02_asmio,ld))
$(foreach t,2_2 2_3 2_4,$(eval $(call asmprog,$(t),src/02_asmio,lib)))
02_asmio: 2_1 2_2 2_3 2_4

$(foreach t,3_1 3_2 3_3 3_4,$(eval $(call asmprog,$(t),src/03_strings,lib)))
03_strings: 3_1 3_2 3_3 3_4

$(foreach t,4_1 4_2 4_3 4_4,$(eval $(call task,$(t),src/04_c_32bit/$(t),32)))
04_c_32bit: 4_1 4_2 4_3 4_4

$(foreach t,5_1 5_2 5_3 5_4,$(eval $(call task,$(t),src/05_fpu/$(t),32)))
$(eval $(call task,quadratic,src/05_fpu/quadratic,32))
05_fpu: 5_1 5_2 5_3 5_4 quadratic

$(eval $(call prog,oblicz,src/06_gdb/6_2,oblicz.c,64))
$(eval $(call pair,6_2,src/06_gdb/6_2,32,oblicz.asm,funkcja.c))
06_gdb: oblicz 6_2

$(foreach t,7_1 7_2 7_3 7_4,$(eval $(call task,$(t),src/07_abi64/$(t),64)))
07_abi64: 7_1 7_2 7_3 7_4

$(foreach t,8_1 8_2 8_3,$(eval $(call task,$(t),src/08_cpp/$(t),64)))
08_cpp: 8_1 8_2 8_3

$(foreach t,9_1 9_2 9_3,$(eval $(call task,$(t),src/09_sse/$(t),64)))
09_sse: 9_1 9_2 9_3

$(foreach t,10_1 10_2 10_3,$(eval $(call task,$(t),src/10_intrinsics/$(t),64,$(SIMDFLAGS))))
$(eval $(call prog,addition,src/10_intrinsics/examples,addition.cpp,64,$(SIMDFLAGS)))
$(eval $(call prog,arrays,src/10_intrinsics/examples,arrays.cpp,64,$(SIMDFLAGS)))
$(eval $(call prog,modulo,src/10_intrinsics/examples,modulo.cpp,64,$(SIMDFLAGS)))
10_intrinsics: 10_1 10_2 10_3 addition arrays modulo

$(foreach t,11_1 11_2 11_3,$(eval $(call task,$(t),src/11_simd/$(t),32)))

MINMAX := src/11_simd/minmax
$(eval $(call pair,minmax_32bit,$(MINMAX),32,minmax_32bit.asm,main.cpp))
$(eval $(call pair,minmax_32bit_simd,$(MINMAX),32,minmax_32bit_simd.asm,main.cpp))
$(eval $(call pair,minmax_64bit,$(MINMAX),64,minmax_64bit.asm,main.cpp))
$(eval $(call pair,minmax_64bit_simd,$(MINMAX),64,minmax_64bit_simd.asm,main.cpp))
$(eval $(call pair,minmax_cpp,$(MINMAX),64,minmax.cpp,main.cpp,$(SIMDFLAGS)))
11_simd: 11_1 11_2 11_3 minmax_32bit minmax_32bit_simd minmax_64bit \
         minmax_64bit_simd minmax_cpp

$(foreach t,12_1 12_2 12_3,$(eval $(call task,$(t),src/12_cpp_objects/$(t),64)))
12_cpp_objects: 12_1 12_2 12_3

$(eval $(call task,spr1,src/sprawdziany/spr1,32))
$(eval $(call task,spr2,src/sprawdziany/spr2,64))
$(eval $(call task,cpp_64bit,src/sprawdziany/cpp_64bit,64))
$(eval $(call task,fpu_32bit,src/sprawdziany/fpu_32bit,32))
sprawdziany: spr1 spr2 cpp_64bit fpu_32bit

$(eval $(call pair,uruchom,materials/exam,64,uruchom.asm,uruchom.cpp))
$(eval $(call pair,przetworz,materials/exam,64,przetworz.asm,przetworz.cpp))
$(eval $(call pair,sumuj,materials/exam,32,sumuj.asm,sumuj.c))
exam: uruchom przetworz sumuj

$(eval $(call asmprog,starter,$(LIBDIR),lib))
$(eval $(call asmprog,example,$(LIBDIR),lib))
lib: starter example

all: guard $(BINS)

guard:
ifneq ($(NATIVE),yes)
ifndef ALLOW_NATIVE_BUILD
	@echo "this repo builds x86 linux binaries. you are on $(HOST_OS)/$(HOST_ARCH)."
	@echo "use the container instead:"
	@echo "    make docker-image"
	@echo "    make docker-all"
	@echo "(override with ALLOW_NATIVE_BUILD=1 if your toolchain can cross-compile)"
	@exit 1
endif
endif

list:
	@printf '%s\n' $(sort $(TASKS)) | paste -d' ' - - - - | column -t

clean:
	rm -rf $(BUILD)

help:
	@sed -n '2,15p' Makefile | sed 's/^# \{0,1\}//'

.PHONY: all guard list clean help $(CHAPTERS)

IMAGE := prognisk-dev
DOCKER ?= docker
PLAT := --platform linux/amd64

docker-image:
	$(DOCKER) build $(PLAT) -t $(IMAGE) docker

docker-shell:
	$(DOCKER) run --rm -it $(PLAT) -v "$(ROOT)":/work -w /work $(IMAGE) bash

docker-%:
	$(DOCKER) run --rm -t $(PLAT) -v "$(ROOT)":/work -w /work $(IMAGE) make $*

.PHONY: docker-image docker-shell
