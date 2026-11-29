#include "kernel.h"
#include "idt/idt.h"
#include "memory/heap/kheap.h"
#include <stddef.h>
#include <stdint.h>

uint16_t *video_mem = 0;
uint16_t terminal_row = 0;
uint16_t terminal_col = 0;

uint16_t terminal_make_char(char c, char color) {
  return (color << 8) | c; // endianess is little so this will give char|color
}

size_t strlen(const char *str) {
  size_t len = 0;
  while (str[len] != '\0')
    len++;
  return len;
}

void terminal_putchar(int x, int y, char c, char color) {
  video_mem[y * VGA_WIDTH + x] = terminal_make_char(c, color);
}
void terminal_writechar(char c, int color) {
  if (c == '\n') {
    terminal_col++;
    terminal_row = 0;
    return;
  }
  terminal_putchar(terminal_row, terminal_col, c, color);
  terminal_row++;
  if (terminal_row >= VGA_WIDTH) {
    terminal_col++;
    terminal_row = 0;
  }
}

void terminal_print(const char *str, char color) {
  size_t len = strlen(str);
  for (int i = 0; i < len; i++)
    terminal_writechar(str[i], color);
}

void terminal_println(const char *str, char color) {
  terminal_print(str, color);
  terminal_col++;
  terminal_row = 0;
}

void terminal_initialize() {
  video_mem = (uint16_t *)(0xB8000);
  for (int x = 0; x < VGA_WIDTH; x++)
    for (int y = 0; y < VGA_HEIGHT; y++)
      terminal_putchar(x, y, ' ', 0);
}

void status_message(const char *str) {
  terminal_print("nacreOs: ", 11);
  terminal_println(str, 15);
}

void kernel_main() {
  terminal_initialize();
  terminal_println("Hello World! nacreOs has booted!", 13);

  // initialize the kheap
  status_message("Initilaizing KHeap.");
  kheap_init();

  // initialize the idt
  status_message("Initilaizing IDT.");
  idt_init();

  // start listening for interrupts
  enable_interrupts();
  status_message("Enabled interrupts.");
}
