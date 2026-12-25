/* A small table for each call, from the heap or on the stack. */
#include "../common/bench.h"
enum { REPEAT = 20000 };
static unsigned char x[16];
static volatile int sink;
int distinct_heap(const unsigned char *x, long n), distinct_stack(const unsigned char *x, long n);

static void heap(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        sink = distinct_heap(x, sizeof x);
}

static void stack(void *unused)
{
    (void)unused;
    for (int r = 0; r < REPEAT; r++)
        sink = distinct_stack(x, sizeof x);
}

int main(void)
{
    for (int i = 0; i < 16; i++)
        x[i] = (unsigned char)(i * 7);
    bench_header();
    bench("table on the heap", heap, 0, REPEAT);
    bench("table on the stack", stack, 0, REPEAT);
}
