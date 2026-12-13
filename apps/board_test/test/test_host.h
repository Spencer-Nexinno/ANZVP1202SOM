/*
 * test_host.h — freestanding test runtime for the board_test host regression.
 *
 * The design PC's toolchain (AMD/Vitis bundled gcc) has no C library
 * development headers, so the host test is built with -ffreestanding
 * -nostdlib and uses only these helpers, implemented in test_host.c.
 */

#ifndef TEST_HOST_H
#define TEST_HOST_H

/* Minimal stdarg (no <stdarg.h> available in the freestanding build). */
#if defined(__GNUC__)
typedef __builtin_va_list va_list;
#define va_start(ap, last) __builtin_va_start(ap, last)
#define va_arg(ap, type) __builtin_va_arg(ap, type)
#define va_end(ap) __builtin_va_end(ap)
#else
#error "test_host.h requires a GCC-compatible compiler"
#endif

void *memcpy(void *dst, const void *src, unsigned long len);
void *memset(void *dst, int val, unsigned long len);

void t_printf(const char *fmt, ...);	/* %s %d %u %F (F = tenths-of-degree) */
void t_check(int cond, const char *what);
void t_section(const char *name);
int t_result(void);			/* prints summary, returns exit code */
int t_failures(void);

#endif /* TEST_HOST_H */
