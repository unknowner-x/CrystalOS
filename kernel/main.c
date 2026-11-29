#include <stddef.h>
#include <stdint.h>

#include "gdt.h"
#include "print.h"

void kernel_main()
{
    gdt_init();

    term_init();

    term_print("Hello, World!\n");
    term_print("Welcome to the Crystal OS.\n");
}
