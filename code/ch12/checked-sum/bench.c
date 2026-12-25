/* 4096 small numbers in the closest cache. */
#include "../common/bench.h"
enum { COUNT = 4096, REPEAT = 100 };
int sum(const int *, long);
_Bool sum_checked(const int *, long, int *), sum_wide(const int *, long, int *);
static int x[COUNT];
static volatile int sink;

static void plain(void *p) { (void)p; for (int r = 0; r < REPEAT; r++) sink = sum(x, COUNT); }
static void checked(void *p) { (void)p; int s; for (int r = 0; r < REPEAT; r++) if (sum_checked(x, COUNT, &s)) sink = s; }
static void wide(void *p) { (void)p; int s; for (int r = 0; r < REPEAT; r++) if (sum_wide(x, COUNT, &s)) sink = s; }

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        x[i] = i % 1000 - 300;
    bench_header();
    bench("plain", plain, NULL, (double)COUNT * REPEAT);
    bench("checked", checked, NULL, (double)COUNT * REPEAT);
    bench("wide", wide, NULL, (double)COUNT * REPEAT);
}
