/* Random walks down a tree, for trees of three sizes. */
#include "../common/bench.h"
enum { WALKS = 100000, LARGEST = 1 << 26 };
static int node[LARGEST];
static int wanted[WALKS];
static volatile unsigned sink;
static unsigned size;
unsigned down(const int *node, unsigned size, int x);

static void go(void *unused)
{
    (void)unused;
    unsigned sum = 0;
    for (int w = 0; w < WALKS; w++)
        sum += down(node, size, wanted[w]);
    sink = sum;
}

int main(void)
{
    uint64_t state = 88172645463325252u;
    for (int i = 0; i < LARGEST; i++) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        node[i] = (int)(state >> 33);
        if (i < WALKS)
            wanted[i] = (int)(state >> 20 & 0x7FFFFFFF);
    }
    bench_header();
    for (int bits = 10; bits <= 26; bits += 4) {
        char name[24];
        size = 1u << bits;
        snprintf(name, sizeof name, "%d levels", bits);
        bench(name, go, 0, (double)WALKS * bits);
    }
}
