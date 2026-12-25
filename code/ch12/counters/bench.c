/* 4096 numbers, in the closest cache. They become 0 after a few rounds, which
 * does not change the time. */
#include "../common/bench.h"
enum { COUNT = 4096, REPEAT = 100 };
void twice(int *, int, int), twice_u(int *, unsigned, unsigned), twice_n(int *, size_t);
static int x[COUNT];

static void with_int(void *p) { (void)p; for (int r = 0; r < REPEAT; r++) twice(x, 0, COUNT - 1); }
static void with_unsigned(void *p) { (void)p; for (int r = 0; r < REPEAT; r++) twice_u(x, 0, COUNT - 1); }
static void with_size(void *p) { (void)p; for (int r = 0; r < REPEAT; r++) twice_n(x, COUNT); }

int main(void)
{
    bench_header();
    bench("int, <=", with_int, NULL, (double)COUNT * REPEAT);
    bench("unsigned, <=", with_unsigned, NULL, (double)COUNT * REPEAT);
    bench("size_t, <", with_size, NULL, (double)COUNT * REPEAT);
}
