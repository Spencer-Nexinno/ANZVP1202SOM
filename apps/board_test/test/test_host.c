/*
 * test_host.c — minimal runtime for the host-side policy regression test.
 *
 * The design PC has the AMD/Xilinx toolchains but no C library development
 * headers, so the test cannot use printf/malloc. Everything the test needs
 * (entry point, console output via the write(2) syscall, memcpy/memset, and a
 * tiny formatter) lives here, which lets the test be built with the bundled
 * host gcc using -ffreestanding -nostdlib.
 *
 * Not part of the board build: apps/board_test/test/ is excluded from the Vitis
 * application (only the sources under src/ are compiled).
 */

#include "test_host.h"

#if defined(__x86_64__)

static void t_write(int fd, const char *buf, unsigned long len)
{
	long ret;

	__asm__ volatile("syscall"
			 : "=a"(ret)
			 : "0"(1L), "D"((long)fd), "S"(buf), "d"(len)
			 : "rcx", "r11", "memory");
	(void)ret;
}

static void t_exit(int code)
{
	long ret;

	__asm__ volatile("syscall"
			 : "=a"(ret)
			 : "0"(231L), "D"((long)code)
			 : "rcx", "r11", "memory");
	for (;;) {
	}
}

/* C library entry shim: -nostdlib means we provide _start ourselves. */
extern int test_main(void);

void _start(void)
{
	t_exit(test_main());
}

#else
#error "test_host.c: unsupported host architecture (x86-64 Linux expected)"
#endif

/* ---- freestanding replacements for the few libc symbols we touch ---- */

void *memcpy(void *dst, const void *src, unsigned long len)
{
	unsigned char *d = (unsigned char *)dst;
	const unsigned char *s = (const unsigned char *)src;
	unsigned long i;

	for (i = 0; i < len; i++) {
		d[i] = s[i];
	}
	return dst;
}

void *memset(void *dst, int val, unsigned long len)
{
	unsigned char *d = (unsigned char *)dst;
	unsigned long i;

	for (i = 0; i < len; i++) {
		d[i] = (unsigned char)val;
	}
	return dst;
}

/* ---- tiny output helpers ---------------------------------------------- */

static void t_puts(const char *s, unsigned long len)
{
	t_write(1, s, len);
}

static void t_put_signed(long v)
{
	char buf[24];
	int i = 0;
	int neg = 0;
	unsigned long u;

	if (v < 0) {
		neg = 1;
		u = (unsigned long)(-v);
	} else {
		u = (unsigned long)v;
	}
	do {
		buf[i++] = (char)('0' + (int)(u % 10UL));
		u /= 10UL;
	} while (u != 0UL);
	if (neg != 0) {
		buf[i++] = '-';
	}
	while (i > 0) {
		i--;
		t_write(1, &buf[i], 1);
	}
}

/* fmt supports %s, %d, %u and %F (temperature rendered as "nn.n"). */
void t_printf(const char *fmt, ...)
{
	va_list ap;

	va_start(ap, fmt);
	for (;;) {
		const char *p;
		unsigned long width;

		for (p = fmt; (*p != '\0') && (*p != '%'); p++) {
		}
		width = (unsigned long)(p - fmt);
		if (width > 0UL) {
			t_puts(fmt, width);
		}
		if (*p == '\0') {
			break;
		}
		fmt = p + 1;
		switch (*fmt) {
		case 's':
			{
				const char *s = va_arg(ap, const char *);
				unsigned long n = 0;

				while (s[n] != '\0') {
					n++;
				}
				t_puts(s, n);
			}
			break;
		case 'd':
			t_put_signed((long)va_arg(ap, int));
			break;
		case 'u':
			t_put_signed((long)va_arg(ap, unsigned int));
			break;
		case 'F':
			{
				/* temperature in tenths of a degree, sign-aware */
				int tenths = va_arg(ap, int);
				int t;

				if (tenths < 0) {
					t_write(1, "-", 1);
					tenths = -tenths;
				}
				t = tenths / 10;
				t_put_signed((long)t);
				t_write(1, ".", 1);
				t_put_signed((long)(tenths % 10));
			}
			break;
		case '%':
			t_write(1, "%", 1);
			break;
		default:
			t_write(1, "%?", 2);
			break;
		}
		fmt++;
	}
	va_end(ap);
}

/* ---- assertions -------------------------------------------------------- */

static int t_fail_count;
static int t_check_count;

void t_check(int cond, const char *what)
{
	t_check_count++;
	if (cond != 0) {
		return;
	}
	t_fail_count++;
	t_printf("  FAIL %s\n", what);
}

void t_section(const char *name)
{
	t_printf("\n== %s ==\n", name);
}

int t_result(void)
{
	t_printf("\n%d checks, %d failures\n", t_check_count, t_fail_count);
	if (t_fail_count != 0) {
		t_puts("RESULT: FAIL\n", 13);
		return 1;
	}
	t_puts("RESULT: PASS\n", 13);
	return 0;
}

int t_failures(void)
{
	return t_fail_count;
}
