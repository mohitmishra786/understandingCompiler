#include <benchmark/benchmark.h>

static int digits(unsigned n)
{
    int count = 1;
    for (; n > 9; n /= 10)
        count++;
    return count;
}

// ANCHOR: bench
static void digits_of(benchmark::State &state)
{
    unsigned n = 271828;
    for (auto _ : state) {
        benchmark::DoNotOptimize(n);
        benchmark::DoNotOptimize(digits(n));
    }
}
BENCHMARK(digits_of);
// ANCHOR_END: bench

BENCHMARK_MAIN();
