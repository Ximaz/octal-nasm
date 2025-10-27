/**
 * This C source file is meant to test out the 'octal' procedure written in
 * assembly.
 *
 * The prototype of the procedure is declared, and gcc expects that the octal.o
 * file which contains the 'octal' procedure, will be linked against this file.
 */
#include <stdio.h>

extern unsigned int octal(unsigned int n);

int main(void) {
  unsigned int n = 0;

  // Making sure exactly 1 format flag was correctly filled with user input.
  if (scanf("Enter the number : %u", &n) != 1) {
    return 1;
  }
  printf("0o%u\n", octal(n));
  return 0;
}
