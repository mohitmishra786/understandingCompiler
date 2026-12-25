/* One call of a function in the same file, in another file, and in a shared library. */
#include "../common/bench.h"
enum { CALLS = 100000 };
int tax(int cents);
static volatile int sink;

__attribute__((noinline)) static int near_tax(int cents)
{
    return cents * 19 / 100;
}

static void near(void *p)
{
    int x = 1000;
    (void)p;
    for (int i = 0; i < CALLS; i++)
        x = near_tax(x + i);
    sink = x;
}

static void far(void *p)
{
    int x = 1000;
    (void)p;
    for (int i = 0; i < CALLS; i++)
        x = tax(x + i);
    sink = x;
}

int main(int argc, char **argv)
{
    if (argc < 2) {
        bench_header();
        bench("in the same file", near, NULL, CALLS);
        return 0;
    }
    bench(argv[1], far, NULL, CALLS);
}
