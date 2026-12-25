#include <stdint.h>

// ANCHOR: chain
/* Each round needs the result of the round before. */
uint32_t chain_by(uint32_t x, uint32_t divisor, long rounds)
{
    for (long i = 0; i < rounds; i++)
        x = x / divisor + 4000000000u;
    return x;
}

uint32_t chain_by_10(uint32_t x, long rounds)
{
    for (long i = 0; i < rounds; i++)
        x = x / 10 + 4000000000u;
    return x;
}
// ANCHOR_END: chain
