/* The total of 1024 readings. */
#include "../common/bench.h"
long total(const int *reading, int n);
enum { COUNT = 1024, REPEAT = 200 };
static int reading[COUNT];
static volatile long sink;

static void all(void *p)
{
    (void)p;
    for (int r = 0; r < REPEAT; r++)
        sink = total(reading, COUNT);
}

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        reading[i] = i;
    bench_header();
    bench("total", all, NULL, (double)COUNT * REPEAT);
}
