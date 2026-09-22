# toolchain and host detection

NASM ?= nasm
LD   ?= ld
# make predefines CC=cc and CXX=g++, so ?= never fires. override its defaults
# but still respect a CC/CXX passed in the environment or on the command line.
CC  := $(if $(filter default,$(origin CC)),gcc,$(CC))
CXX := $(if $(filter default,$(origin CXX)),g++,$(CXX))

BUILD  ?= build
LIBDIR := lib/asm64_io

HOST_OS   := $(shell uname -s)
HOST_ARCH := $(shell uname -m)

# everything here is x86 linux: elf32/elf64 objects, -m32 multilib, system v abi
NATIVE := no
ifeq ($(HOST_OS),Linux)
ifneq (,$(filter $(HOST_ARCH),x86_64 i386 i486 i586 i686))
NATIVE := yes
endif
endif

WARN     := -Wall -Wextra
OPT      := -O0 -g
CFLAGS   := $(WARN) $(OPT) -fno-pie
CXXFLAGS := $(WARN) $(OPT) -fno-pie
LDFLAGS  := -no-pie

# sse4.1 is the highest level any source needs (_mm_max_epu32); no avx anywhere,
# so this stays valid under emulation on apple silicon
SIMDFLAGS := -msse4.2

M32 := -m32
M64 := -m64
