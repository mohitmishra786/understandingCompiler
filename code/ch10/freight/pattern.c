/* Random parcels that repeat after `period` parcels. How long a pattern can
 * the processor learn? */
#include "../common/bench.h"
enum { COUNT = 1 << 20 };
static int grams[COUNT];
static volatile long sink;
long freight(const int *grams, long n, int limit);
static void go(void *unused) { (void)unused; sink = freight(grams, COUNT, 1); }

int main(void)
{
    uint64_t state = 88172645463325252u;
    static int once[COUNT];
    for (int i = 0; i < COUNT; i++) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        once[i] = (int)(state >> 40 & 3);
    }
    bench_header();
    for (int period = 64; period <= COUNT; period *= 4) {
        char name[24];
        for (int i = 0; i < COUNT; i++)
            grams[i] = once[i % period];
        snprintf(name, sizeof name, "period %d", period);
        bench(name, go, 0, COUNT);
    }
}
