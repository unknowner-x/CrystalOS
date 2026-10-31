FROM ubuntu:26.04

WORKDIR /crystal

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        build-essential \
        clang \
        lld \
        xorriso \
        qemu-system-x86 \
        grub-common \
        cmake \
        git \
        && \
    rm -rf /var/lib/apt/lists/* #减小体积

CMD ["/bin/bash"]
