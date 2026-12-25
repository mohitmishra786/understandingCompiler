/* The plain loop and the one with overlapped rounds. */
#include "../common/bench.h"
enum { COUNT = 1000, REPEAT = 200 };
void line(float *restrict, const float *restrict, float, long);
void line_overlapped(float *restrict, const float *restrict, float, long);
static float a[COUNT], b[COUNT];

static void run_plain(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        line(a, b, 1.5f, COUNT);
}

static void run_overlapped(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        line_overlapped(a, b, 1.5f, COUNT);
}

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        b[i] = (float)i;
    bench_header();
    bench("plain", run_plain, 0, (double)COUNT * REPEAT);
    bench("overlapped", run_overlapped, 0, (double)COUNT * REPEAT);
}
