/* Many short arrays, and one long one. Time for each call. */
#include "../common/bench.h"
enum { CALLS = 4096, LONG = 4096 };
uint32_t sum(const uint32_t *, long);
static uint32_t x[LONG];
static unsigned char length[CALLS];
static volatile uint32_t sink;

static void run_short(void *unused)
{
    (void)unused;
    for (int r = 0; r < CALLS; r++)
        sink = sum(x, length[r]);
}

static void run_long(void *unused)
{
    (void)unused;
    for (int r = 0; r < 16; r++)
        sink = sum(x, LONG);
}

int main(void)
{
    uint32_t seed = 1;
    for (int i = 0; i < CALLS; i++) {
        seed = seed * 1664525 + 1013904223;
        length[i] = seed >> 29; /* 0 to 7 */
        x[i] = seed;
    }
    bench_header();
    bench("0 to 7 numbers", run_short, 0, CALLS);
    bench("4096 numbers", run_long, 0, 16);
}
