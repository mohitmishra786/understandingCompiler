/* Read every number of a large array, then every second, fourth and so on. */
#include "../common/bench.h"
enum { COUNT = 1 << 25 };
static int x[COUNT];
static volatile long sink;
long sum_every(const int *x, long n, long step);

static void go(void *step)
{
    sink = sum_every(x, COUNT, *(long *)step);
}

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        x[i] = i;
    bench_header();
    for (long step = 1; step <= 128; step *= 2) {
        char name[24];
        snprintf(name, sizeof name, "step %ld", step);
        bench(name, go, &step, (double)COUNT / step);
    }
}
