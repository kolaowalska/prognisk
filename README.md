# prognisk

this repo contains my x86 assembly coursework — nasm, 32- and 64-bit, linked against C and C++.

## building

```bash
make  # everything
make 9_2  # one task
make run-9_2  # build it and run it from its own dir
make 09_sse  # one chapter
make clean  # remove build/
```

`run-<id>` runs from the task's source directory, which matters for the bitmap tasks (bc they `fopen` relative paths).

### on linux

you need `nasm`, `make`, and gcc with multilib for the 32-bit chapters:

```bash
sudo apt install nasm make gcc g++ gcc-multilib g++-multilib gdb
```

### on macOS (or anything else)

these are x86 linux binaries (elf32/elf64 objects, system V ABI, `-m32`), so nothing here builds natively on macOS. use the container instead:

```bash
make docker-image # once
make docker-all # or docker-9_2, docker-clean, etc.
make docker-shell # a shell inside it
```

on apple silicon the image is amd64 and runs emulated; any `make X` has a `make docker-X` counterpart.

`make` refuses to run natively off x86 linux, so you can override with `ALLOW_NATIVE_BUILD=1` if you have a cross
toolchain.

## layout

runnable chapters are located in `src/`:

| chapter | what it covers | bits |
|---|---|---|
| `01_intro` | raw syscalls, `_start`, linked bare with `ld` | 64 |
| `02_asmio` | first programs against `asm64_io` | 64 |
| `03_strings` | arrays, string/int conversion, ciphers | 64 |
| `04_c_32bit` | assembly routines called from C | 32 |
| `05_fpu` | the x87 fpu | 32 |
| `06_gdb` | debugging (mostly prebuilt binaries) | — |
| `07_abi64` | system V x86-64: integer and float arguments, structs | 64 |
| `08_cpp` | C++ name mangling, string instructions, a `BigInt` class | 64 |
| `09_sse` | SSE by hand, over arrays and bitmaps | 64 |
| `10_intrinsics` | the same work through compiler intrinsics | 64 |
| `11_simd` | simd throughput | 32/64 |
| `12_cpp_objects` | reaching into C++ objects (vtables, rtti, varargs) | 64 |

## things that are not built (on purpose)
- **`src/06_gdb`** — `hello64`, `oblicz32` and `pass*.exe` ship prebuilt on
  purpose (finding the bug in them was the exercise)
- **`src/06_gdb/6_2/oblicz_gdb.asm`** — a gdb disassembly transcript
- **`*.s` files** (in `08_cpp`, `sprawdziany`, `10_intrinsics/examples`) are
  compiler output kept for reading, and`*.asm` is what gets assembled
- **`src/sprawdziany/spr4`**


