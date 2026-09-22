# x86 linux toolchain for the whole repo. amd64 on purpose: the sources are
# nasm elf32/elf64 with the system v abi, so on apple silicon this runs
# emulated. slow to build, correct to run.
FROM --platform=linux/amd64 debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
        make \
        nasm \
        gcc \
        g++ \
        gcc-multilib \
        g++-multilib \
        gdb \
        file \
        less \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work
CMD ["make"]
