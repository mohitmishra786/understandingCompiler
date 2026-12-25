/* The same parcels, sorted and mixed, and with more and more heavy ones. The
 * last column counts the jumps for which the processor guessed wrong. */
#include "../common/bench.h"
enum { COUNT = 1000000 };
static int grams[COUNT];
static volatile long sink;
long freight(const int *grams, long n, int limit);

static uint32_t random_number(void)
{
    static uint64_t state = 88172645463325252u;
    state ^= state << 13, state ^= state >> 7, state ^= state << 17;
    return (uint32_t)(state >> 32);
}

static void go(void *limit) { sink = freight(grams, COUNT, *(int *)limit); }

static void measure(const char *name, int limit)
{
    uint64_t before = 0, after = 0;
    bench(name, go, &limit, COUNT);
#ifdef __linux__
    int fd = bench_open(PERF_COUNT_HW_BRANCH_MISSES);
    if (bench_read(fd, &before)) {
        go(&limit);
        if (bench_read(fd, &after) && after > before)
            printf("%-24s %8.3f wrong guesses\n", "", (double)(after - before) / COUNT);
        close(fd);
    }
#endif
}

static int by_weight(const void *a, const void *b)
{
    return *(const int *)a - *(const int *)b;
}

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        grams[i] = (int)(random_number() % 10000);
    bench_header();
    for (int heavy = 0; heavy <= 100; heavy += 10) {
        char name[24];
        snprintf(name, sizeof name, "%d%% heavy", heavy);
        measure(name, 9999 - 100 * heavy);
    }
    qsort(grams, COUNT, sizeof *grams, by_weight);
    measure("50% heavy, sorted", 4999);
}
