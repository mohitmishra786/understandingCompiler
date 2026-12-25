/* Two rows of 4096 bytes, which fit into the nearest cache. */
#include "../common/bench.h"
int dot_bytes(const unsigned char *x, const signed char *w, long n);
static unsigned char x[4096];
static signed char w[4096];
static volatile int sink;
static void go(void *unused) { (void)unused; for (int r = 0; r < 200; r++) sink = dot_bytes(x, w, sizeof x); }

int main(void)
{
    for (unsigned i = 0; i < sizeof x; i++)
        x[i] = (unsigned char)(i * 37), w[i] = (signed char)(i % 251 - 125);
    bench_header();
    bench("64 products", go, 0, 200.0 * sizeof x / 64);
}
