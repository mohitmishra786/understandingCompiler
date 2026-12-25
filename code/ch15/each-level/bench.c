/* 1024 days, and half of them are sunny, in no order. */
#include "../common/bench.h"
int sunny(const int *minutes, int days);
enum { DAYS = 1024, REPEAT = 100 };
static int minutes[DAYS];
static volatile int sink;

static void year(void *p)
{
    (void)p;
    for (int r = 0; r < REPEAT; r++)
        sink = sunny(minutes, DAYS);
}

int main(int argc, char **argv)
{
    unsigned x = 1;
    for (int i = 0; i < DAYS; i++, x = x * 1103515245 + 12345)
        minutes[i] = x >> 16 & 127;
    if (argc < 2)
        bench_header();
    else
        bench(argv[1], year, NULL, (double)DAYS * REPEAT);
}
