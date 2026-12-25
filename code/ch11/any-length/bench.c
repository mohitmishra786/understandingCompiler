/* The same loop for short and long arrays, in nanoseconds for one number. */
#include "../common/bench.h"
void warmer(int *degrees, long n, int by);
static int x[4096];
static volatile long hidden;

static void go(void *n)
{
    hidden = *(long *)n;
    long size = hidden;
    for (long done = 0; done < 65536; done += size)
        warmer(x, size, 1);
}

int main(void)
{
    static long sizes[] = {3, 7, 8, 15, 16, 100, 4096};
    bench_header();
    for (unsigned i = 0; i < sizeof sizes / sizeof *sizes; i++) {
        char name[24];
        long calls = (65536 + sizes[i] - 1) / sizes[i];
        snprintf(name, sizeof name, "%ld numbers", sizes[i]);
        bench(name, go, &sizes[i], (double)(calls * sizes[i]));
    }
}
