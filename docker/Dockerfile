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
