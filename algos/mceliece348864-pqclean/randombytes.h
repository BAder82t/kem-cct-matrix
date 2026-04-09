/* Stub randombytes.h for codegen-only compilation (Day 6 KEM-CCT-Matrix).
 * We don't link, only emit assembly via -S, so the body is irrelevant. */
#ifndef RANDOMBYTES_H
#define RANDOMBYTES_H
#include <stddef.h>
int randombytes(unsigned char *buf, size_t n);
#endif
