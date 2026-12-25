/* 4096 random numbers, and half of them are below the limit. They are copied
 * back before each run. */
#include "../common/bench.h"
enum { COUNT = 4096, REPEAT = 100 };
typedef void function(int *sound, long n, int quiet);
extern function gate, gate_always;
static int fresh[COUNT], x[COUNT];

static void go(void *which)
{
    function *f = *(function **)which;
    for (int r = 0; r < REPEAT; r++) {
        memcpy(x, fresh, sizeof x);
        f(x, COUNT, 0);
    }
}

int main(void)
{
    uint64_t state = 88172645463325252u;
    for (int i = 0; i < COUNT; i++) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        fresh[i] = (int)(state >> 32);
    }
    bench_header();
    function *some = gate, *all = gate_always;
    bench("gate", go, &some, (double)COUNT * REPEAT);
    bench("gate_always", go, &all, (double)COUNT * REPEAT);
}
