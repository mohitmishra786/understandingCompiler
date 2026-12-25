/* The key of a text that is mostly spaces, in a pattern that can be guessed,
 * and of one that is half spaces in random places. */
#include "../common/bench.h"
enum { COUNT = 100000 };
static unsigned char rare[COUNT], mixed[COUNT];
static volatile unsigned sink;
unsigned key_of(const unsigned char *x, long n);

static void go(void *x) { for (int r = 0; r < 10; r++) sink = key_of(x, COUNT); }

int main(void)
{
    uint64_t state = 88172645463325252u;
    for (int i = 0; i < COUNT; i++) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        rare[i] = i % 50 ? ' ' : 'x';
        mixed[i] = state >> 40 & 1 ? ' ' : 'x';
    }
    bench_header();
    bench("a letter in 50", go, rare, 10.0 * COUNT);
    bench("letters at random", go, mixed, 10.0 * COUNT);
}
