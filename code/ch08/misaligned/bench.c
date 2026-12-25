/* Load 8 bytes from places that are more and more inconvenient. */
#include "../common/bench.h"
enum { COUNT = 256, REPEAT = 1000 };
_Alignas(4096) static char bytes[COUNT * 64 + 4096];
static volatile uint64_t sink;
uint64_t sum_words(const char *p, long n, long step);

struct job { long start, count, step; };

static void go(void *arg)
{
    struct job *j = arg;
    for (int r = 0; r < REPEAT * COUNT / j->count; r++)
        sink = sum_words(bytes + j->start, j->count, j->step);
}

int main(void)
{
    struct job jobs[] = {{0, COUNT, 64}, {3, COUNT, 64}, {60, COUNT, 64}, {4092, 4, 4096}};
    const char *names[] = {"at a multiple of 8", "3 bytes further", "across two lines", "across two pages"};
    for (size_t i = 0; i < sizeof bytes; i++)
        bytes[i] = (char)i;
    bench_header();
    for (int i = 0; i < 4; i++)
        bench(names[i], go, &jobs[i], (double)COUNT * REPEAT);
}
