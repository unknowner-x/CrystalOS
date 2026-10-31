.extern kernel_main ;

.global boot

.set MB_MAGIC, 0x1BADB002 //GRUB 魔数
.set MB_FLAGS, (1 << 0) | (1 << 1) //这告诉 GRUB 1: 在页面边界加载模块，2: 提供内存映射（这在后续开发中很有用）
.set MB_CHECKSUM, (0 - (MB_MAGIC + MB_FLAGS)) //校验和。

.section .multiboot
	.align 4 // 确保以下数据按 4 字节的倍数对齐
	.long MB_MAGIC
	.long MB_FLAGS
	.long MB_CHECKSUM

.section .bss
    .align 16
    stack_bottom:
        .skip 4096 //4096字节
    stack_top:

.section .text
    boot:
        mov $stack_top, %esp
        call kernel_main

        hang:
            cli
            hlt
            jmp hang