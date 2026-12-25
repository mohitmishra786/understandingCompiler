/* A walk through stops in random order. Each address is known only when the
 * load before it is done, so the time for one step is the time of one load. */
#include "../common/bench.h"
#include "c/walk.h"
enum { STEPS = 1000000, LARGEST = 1 << 22 };
static struct stop stops[LARGEST];
static int order[LARGEST];
static const struct stop *volatile sink;

/* One round trip through the first n stops, in random order. */
static void connect(int n)
{
    uint64_t state = 88172645463325252u;
    for (int i = 0; i < n; i++)
        order[i] = i;
    for (int i = n - 1; i > 0; i--) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        int k = (int)(state % (uint64_t)(i + 1)), old = order[i];
        order[i] = order[k];
        order[k] = old;
    }
    for (int i = 0; i < n; i++)
        stops[order[i]].next = &stops[order[(i + 1) % n]];
}

static void go(void *unused)
{
    (void)unused;
    sink = walk(stops, STEPS);
}

int main(void)
{
    bench_header();
    for (int kb = 16; kb <= LARGEST / 16; kb *= 2) {
        char name[20];
        connect(kb * 16);
        snprintf(name, sizeof name, "%d KB", kb);
        bench(name, go, 0, STEPS);
    }
}
