/* Random numbers, half of them above the limit. They are copied back before
 * each run, so that there is always something to do. */
#include "../common/bench.h"
enum { COUNT = 4096, REPEAT = 200 };
static int fresh[COUNT], x[COUNT];
void limit_one(int *x, long n, int most), limit_four(int *x, long n, int most);
static void nothing(int *p, long n, int most) { (void)n; (void)most; __asm__ volatile("" : : "r"(p) : "memory"); }
struct work { void (*run)(int *, long, int); };

static void go(void *arg)
{
    struct work *w = arg;
    for (int r = 0; r < REPEAT; r++) {
        memcpy(x, fresh, sizeof x);
        w->run(x, COUNT, 1 << 30);
    }
}

int main(void)
{
    uint64_t state = 88172645463325252u;
    for (int i = 0; i < COUNT; i++) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        fresh[i] = (int)(state >> 33);
    }
    struct work copy = {nothing}, one = {limit_one}, four = {limit_four};
    bench_header();
    bench("only the copy", go, &copy, (double)COUNT * REPEAT);
    bench("one at a time", go, &one, (double)COUNT * REPEAT);
    bench("four at a time", go, &four, (double)COUNT * REPEAT);
}
