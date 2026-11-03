#ifndef CRYSTALOS_PRINT_H
#define CRYSTALOS_PRINT_H

#include <stddef.h>
#include <stdint.h>

extern volatile uint16_t* vga_buffer;

void term_init();
void term_putc(char c);
void term_print(const char* str);

#endif //CRYSTALOS_PRINT_H
