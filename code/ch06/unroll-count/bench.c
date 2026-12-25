/* One addition per round, and four. */
#include "../common/bench.h"
enum { COUNT = 1000, REPEAT = 200 };
void add(float *, const float *, const float *, long);
void add_four(float *, const float *, const float *, long);
static float a[COUNT], b[COUNT], c[COUNT];

static void run_plain(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        add(a, b, c, COUNT);
}

static void run_four(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        add_four(a, b, c, COUNT);
}

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        b[i] = (float)i, c[i] = 0.5f;
    bench_header();
    bench("1 per round", run_plain, 0, (double)COUNT * REPEAT);
    bench("4 per round", run_four, 0, (double)COUNT * REPEAT);
}
