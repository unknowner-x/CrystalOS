cmake_minimum_required(VERSION 3.28.1)
project(CrystalOS LANGUAGES C ASM)

set(CMAKE_C_STANDARD 17)
set(CMAKE_C_COMPILER clang)
set(CMAKE_ASM_COMPILER clang)

if (CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "x86_64|AMD64")
    set(TARGET_ARCH x86_64)
    include_directories(${PROJECT_SOURCE_DIR}/arch/x86/include)
else()
    set(TARGET_ARCH x86_64)
    include_directories(${PROJECT_SOURCE_DIR}/arch/x86/include)
    message(STATUS "This architecture is not yet supported, defaulting to ${TARGET_ARCH}")
endif()

include_directories(${PROJECT_SOURCE_DIR}/include)

add_executable(kernel)

target_compile_options(kernel PRIVATE
        --target=i686-elf
        -ffreestanding
        -march=i686
        -Wall -Wextra -O2 -g
)

target_link_options(kernel PRIVATE
        --target=i686-elf
        -fuse-ld=lld
        -nostdlib -nostartfiles -static -no-pie
        -Wl,-m,elf_i386
        -Wl,-T,${PROJECT_SOURCE_DIR}/arch/x86/boot/linker.ld
        -Wl,-z,noexecstack
        -Wl,--nmagic
)

add_subdirectory(kernel)

add_custom_target(run
        DEPENDS ISO
        COMMAND qemu-system-i386
        -cdrom ${CMAKE_BINARY_DIR}/CrystalOS.iso
        -serial stdio
)