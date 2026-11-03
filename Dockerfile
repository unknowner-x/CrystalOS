FROM ubuntu:26.04

WORKDIR /crystal

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        build-essential \
        clang \
        lld \
        cmake \
        git \
        xorriso \
        qemu-system-x86 \
        grub-common \
        grub-pc-bin \
        grub-efi-amd64-bin \
        mtools \
        && \
    rm -rf /var/lib/apt/lists/* #减小体积

CMD ["/bin/bash"]
