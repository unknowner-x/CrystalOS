file(GLOB_RECURSE SRC ${CMAKE_CURRENT_SOURCE_DIR}/*.c)
file(GLOB_RECURSE X86_SRC 
        ${PROJECT_SOURCE_DIR}/arch/x86/*.S
        ${PROJECT_SOURCE_DIR}/arch/x86/*.c
)

target_sources(kernel PRIVATE 
        ${SRC} 
        ${X86_SRC}
)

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

set_target_properties(kernel PROPERTIES
        LINK_DEPENDS ${PROJECT_SOURCE_DIR}/arch/x86/boot/linker.ld
)

set_target_properties(kernel PROPERTIES OUTPUT_NAME "kernel.elf")

set(ISO_DIR      ${CMAKE_BINARY_DIR}/isodir)
set(GRUB_CFG_SRC ${PROJECT_SOURCE_DIR}/bootloader/grub/grub.cfg)
set(GRUB_CFG_DST ${ISO_DIR}/boot/grub/grub.cfg)

add_custom_target(ISO ALL
        DEPENDS kernel
        COMMAND ${CMAKE_COMMAND} -E make_directory ${ISO_DIR}/boot/grub
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            ${GRUB_CFG_SRC} ${GRUB_CFG_DST}
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            $<TARGET_FILE:kernel> ${ISO_DIR}/boot/kernel.elf
        COMMAND grub-mkrescue ${ISO_DIR} -o ${CMAKE_BINARY_DIR}/CrystalOS.iso
        VERBATIM
)

add_custom_target(run
    DEPENDS ISO
    COMMAND qemu-system-i386 -cdrom ${CMAKE_BINARY_DIR}/CrystalOS.iso
)