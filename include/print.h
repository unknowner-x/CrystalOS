#ifndef CRYSTALOS_PRINT_H
#define CRYSTALOS_PRINT_H

#include <stddef.h>
#include <stdint.h>

volatile uint16_t* vga_buffer = (uint16_t*)0xB8000;

const int VGA_COLS = 80;
const int VGA_ROWS = 25;



void term_init();
void term_putc(char c);
void term_print(const char* str);

#endif //CRYSTALOS_PRINT_H
