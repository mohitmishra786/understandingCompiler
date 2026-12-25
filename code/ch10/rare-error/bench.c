/* 100,000 readings, and one in a thousand of them has to be repaired. */
#include "../common/bench.h"
enum { COUNT = 100000, REPEAT = 20 };
static int x[COUNT];
void clean(int *, long), clean_rare(int *, long), clean_wrong(int *, long);
int repair(int reading) { return -reading; }
struct work { void (*run)(int *, long); };

static void go(void *arg)
{
    struct work *w = arg;
    for (int r = 0; r < REPEAT; r++) {
        for (int i = 0; i < COUNT; i += 1000)
            x[i] = -5;
        w->run(x, COUNT);
    }
}

int main(void)
{
    struct work plain = {clean}, rare = {clean_rare}, wrong = {clean_wrong};
    bench_header();
    bench("no hint", go, &plain, (double)COUNT * REPEAT);
    bench("expect no", go, &rare, (double)COUNT * REPEAT);
    bench("expect yes", go, &wrong, (double)COUNT * REPEAT);
}
