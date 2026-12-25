/* Count the ones of random numbers in three ways. The sum is kept. */
#include "../common/bench.h"
int ones(uint32_t x), ones_loop(uint32_t x), ones_neighbors(uint32_t x);

enum { COUNT = 4096, REPEAT = 200 };
static uint32_t numbers[COUNT];
static volatile long sink;

struct job { int (*count)(uint32_t); };

static void work(void *arg)
{
    int (*count)(uint32_t) = ((struct job *)arg)->count;
    long sum = 0;
    for (int r = 0; r < REPEAT; r++)
        for (int i = 0; i < COUNT; i++)
            sum += count(numbers[i]);
    sink = sum;
}

int main(void)
{
    uint32_t x = 1;
    for (int i = 0; i < COUNT; i++) {
        x = x * 1664525 + 1013904223;
        numbers[i] = x ^ x >> 16;
    }
    struct job loop = {ones_loop}, neighbors = {ones_neighbors}, builtin = {ones};
    bench_header();
    bench("loop", work, &loop, (double)COUNT * REPEAT);
    bench("neighbors", work, &neighbors, (double)COUNT * REPEAT);
    bench("builtin", work, &builtin, (double)COUNT * REPEAT);
}
