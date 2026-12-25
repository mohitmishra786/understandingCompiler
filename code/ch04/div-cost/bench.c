/* The time of a division in a chain, by a variable and by a constant. */
#include "../common/bench.h"
uint32_t chain_by(uint32_t x, uint32_t divisor, long rounds);
uint32_t chain_by_10(uint32_t x, long rounds);

enum { ROUNDS = 1000000 };
static volatile uint32_t divisor = 10, sink;

static void variable(void *arg)
{
    (void)arg;
    sink = chain_by(1, divisor, ROUNDS);
}

static void constant(void *arg)
{
    (void)arg;
    sink = chain_by_10(1, ROUNDS);
}

int main(void)
{
    bench_header();
    bench("divisor in a variable", variable, 0, ROUNDS);
    bench("divisor is 10", constant, 0, ROUNDS);
}
