# prognisk

x86 assembly coursework — nasm, 32- and 64-bit, linked against C and C++.

Everything builds from one Makefile at the root. Binaries and objects go to
`build/`, mirroring the source path, so the source tree stays clean.

## building

```bash
make                  # everything
make 9_2              # one task
make run-9_2          # build it and run it, from its own directory
make 09_sse           # one chapter
make list             # every task id
make clean
```

`run-<id>` runs from the task's source directory, which matters for the bitmap
tasks — they `fopen` relative paths.

### on linux

You need `nasm`, `make`, and gcc with multilib for the 32-bit chapters:

```bash
sudo apt install nasm make gcc g++ gcc-multilib g++-multilib gdb
```

### on macos, or anything else

These are x86 linux binaries — elf32/elf64 objects, System V ABI, `-m32`.
Nothing here builds natively on macOS. Use the container:

```bash
make docker-image     # once
make docker-all       # or docker-9_2, docker-list, docker-clean, ...
make docker-shell     # a shell inside it
```

On Apple silicon the image is amd64 and runs emulated: slow to build, correct
to run. Any `make X` has a `make docker-X` counterpart.

`make` refuses to run natively off x86 linux rather than emitting a wall of
assembler errors. Override with `ALLOW_NATIVE_BUILD=1` if you have a cross
toolchain.

## layout

```
Makefile          the manifest — every task is one line
mk/               config.mk (toolchain), rules.mk (rule generators)
docker/           the amd64 toolchain image
lib/asm64_io/     tomasz kapela's i/o library, plus its two demo programs
materials/        course pdfs and the exam papers
scripts/scratch   build and run a directory that isn't in the manifest yet
src/              the chapters
```

| chapter | what it covers | bits |
|---|---|---|
| `01_intro` | raw syscalls, `_start`, linked bare with `ld` | 64 |
| `02_asmio` | first programs against `asm64_io` | 64 |
| `03_strings` | arrays, string/int conversion, the gaderypoluki cipher | 64 |
| `04_c_32bit` | assembly routines called from C | 32 |
| `05_fpu` | the x87 fpu | 32 |
| `06_gdb` | debugging — mostly prebuilt binaries, see below | — |
| `07_abi64` | System V x86-64: integer and float arguments, structs | 64 |
| `08_cpp` | C++ name mangling, string instructions, a `BigInt` class | 64 |
| `09_sse` | SSE by hand, over arrays and bitmaps | 64 |
| `10_intrinsics` | the same work through compiler intrinsics | 64 |
| `11_simd` | simd throughput, including five `minmax` implementations | 32/64 |
| `12_cpp_objects` | reaching into C++ objects: vtables, rtti, varargs | 64 |
| `sprawdziany` | past tests | 32/64 |

Adding a task is one line in the `Makefile`; `mk/rules.mk` documents the four
generators (`task`, `asmprog`, `prog`, `pair`).

## things that are intentionally not built

- **`src/06_gdb`** — `hello64`, `oblicz32` and `pass*.exe` ship prebuilt on
  purpose: finding the bug in them *is* the exercise. Only the reconstructed
  `6_2/oblicz.c` is ours, and `make oblicz` builds it.
- **`src/06_gdb/6_2/funkcja.c`** expects `long f(short, int, long)`, but
  `oblicz.asm` exports `oblicz`. The two do not link as a pair until one of the
  names changes.
- **`src/06_gdb/6_2/oblicz_gdb.asm`** is a gdb disassembly transcript, not a
  translation unit — it declares no `global`.
- **`src/sprawdziany/spr4`** is a problem statement and driver with no
  implementation yet.
- **`*.s` files** (in `08_cpp`, `sprawdziany`, `10_intrinsics/examples`) are
  compiler output, kept for reading. `*.asm` is what gets assembled.
