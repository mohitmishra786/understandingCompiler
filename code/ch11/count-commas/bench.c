/* 4096 letters, and one in eight is a comma. */
#include "../common/bench.h"
long commas(const char *text, long n);
static char text[4096];
static volatile long sink;
static void go(void *unused) { (void)unused; for (int r = 0; r < 100; r++) sink = commas(text, sizeof text); }

int main(void)
{
    uint32_t state = 2463534242u;
    for (unsigned i = 0; i < sizeof text; i++) {
        state ^= state << 13, state ^= state >> 17, state ^= state << 5;
        text[i] = state >> 29 ? 'x' : ',';
    }
    bench_header();
    bench("commas", go, 0, 100.0 * sizeof text);
}
