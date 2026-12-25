#include "check.h"
uint32_t chain_by(uint32_t, uint32_t, long), ref_chain_by(uint32_t, uint32_t, long);
uint32_t chain_by_10(uint32_t, long), ref_chain_by_10(uint32_t, long);

int main(void)
{
    for (int round = 0; round < 20000; round++) {
        uint32_t x = random_u32(), divisor = random_u32() >> random_below(32) | 1;
        long rounds = random_below(20);
        CHECK_SAME(chain_by(x, divisor, rounds), ref_chain_by(x, divisor, rounds), x);
        CHECK_SAME(chain_by_10(x, rounds), ref_chain_by_10(x, rounds), x);
    }
    puts("ok");
}
