/* The same orders grouped by kind, in a short pattern, and at random. */
#include "../common/bench.h"
#include "c/robot.h"
enum { COUNT = 1 << 20 };
static unsigned char grouped[COUNT], pattern[COUNT], mixed[COUNT];
static volatile long sink;
static void go(void *order) { sink = walk(order, COUNT).x; }

int main(void)
{
    uint64_t state = 88172645463325252u;
    for (int i = 0; i < COUNT; i++) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        grouped[i] = (unsigned char)(i / (COUNT / ORDERS));
        mixed[i] = (unsigned char)(state >> 40 & 7);
        pattern[i] = mixed[i % 16];
    }
    bench_header();
    bench("grouped", go, grouped, COUNT);
    bench("a pattern of 16", go, pattern, COUNT);
    bench("random", go, mixed, COUNT);
}
