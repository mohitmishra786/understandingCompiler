#include <stdint.h>

// ANCHOR: sum
uint32_t sum(const uint32_t *x, long n)
{
    uint32_t total = 0;
    for (long i = 0; i < n; i++)
        total += x[i] ^ (total >> 3);
    return total;
}
// ANCHOR_END: sum
