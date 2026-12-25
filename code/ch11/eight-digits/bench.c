/* A table of 1000 random numbers with eight digits each. */
#include "../common/bench.h"
uint32_t eight_plain(const char *), eight_digits(const char *);
static char text[8 * 1000 + 8];
static volatile uint32_t sink;
struct work { uint32_t (*run)(const char *); };

static void go(void *w)
{
    uint32_t sum = 0;
    for (int r = 0; r < 100; r++)
        for (int i = 0; i < 1000; i++)
            sum += ((struct work *)w)->run(text + 8 * i);
    sink = sum;
}

int main(void)
{
    uint32_t state = 2463534242u;
    for (int i = 0; i < 1000; i++) {
        state ^= state << 13, state ^= state >> 17, state ^= state << 5;
        snprintf(text + 8 * i, 9, "%08u", (unsigned)(state % 100000000));
    }
    struct work plain = {eight_plain}, pairs = {eight_digits};
    bench_header();
    bench("one digit at a time", go, &plain, 100000);
    bench("eight at once", go, &pairs, 100000);
}
