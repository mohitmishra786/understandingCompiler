/* The time of a program with two phases, and of each phase. */
#include "../common/bench.h"
void make_samples(int *samples, long count, uint32_t seed);
long count_above(const int *samples, long count, int limit);

enum { COUNT = 4096, ROUNDS = 500 };
static int samples[COUNT];
static volatile long sink;

static void first(void *arg)
{
    (void)arg;
    for (int i = 0; i < ROUNDS; i++)
        make_samples(samples, COUNT, (uint32_t)i);
}

static void second(void *arg)
{
    (void)arg;
    for (int i = 0; i < ROUNDS; i++)
        sink = count_above(samples, COUNT, i);
}

static void both(void *arg)
{
    (void)arg;
    for (int i = 0; i < ROUNDS; i++) {
        make_samples(samples, COUNT, (uint32_t)i);
        sink = count_above(samples, COUNT, i);
    }
}

int main(void)
{
    bench_header();
    bench("phase 1", first, 0, (double)COUNT * ROUNDS);
    bench("phase 2", second, 0, (double)COUNT * ROUNDS);
    bench("both", both, 0, (double)COUNT * ROUNDS);
}
