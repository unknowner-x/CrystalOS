cmake_minimum_required(VERSION 3.28.1)
project(CrystalOS LANGUAGES C ASM)

set(CMAKE_C_STANDARD 17)

set(CMAKE_C_COMPILER clang)
set(CMAKE_ASM_COMPILER clang)

add_executable(kernel.elf arch/x86/boot.S main.c print.c)

include_directories(${CMAKE_CURRENT_SOURCE_DIR}/include)

target_compile_options(kernel.elf PRIVATE
        --target=i686-elf
        -ffreestanding
        -march=i686
        -Wall -Wextra -O2 -g
)


target_link_options(kernel.elf PRIVATE
        --target=i686-elf
        -fuse-ld=lld
        -nostdlib -nostartfiles -static -no-pie
        -Wl,-m,elf_i386
        -Wl,-T,${CMAKE_CURRENT_SOURCE_DIR}/linker.ld
        -Wl,-z,noexecstack
        -Wl,--nmagic
)

set_target_properties(kernel.elf PROPERTIES
        LINK_DEPENDS arch/x86/linker.ld
)