/* The points of 1000 players, with a call for each and without one. */
#include "../common/bench.h"
enum { COUNT = 1000, REPEAT = 200 };
static int points[COUNT];
static volatile long sink;

long total_far(const int *points, long n);
long total_near(const int *points, long n);

static void far(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        sink = total_far(points, COUNT);
}

static void near(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        sink = total_near(points, COUNT);
}

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        points[i] = i * 37 % 150;
    bench_header();
    bench("with a call", far, 0, (double)COUNT * REPEAT);
    bench("without a call", near, 0, (double)COUNT * REPEAT);
}
