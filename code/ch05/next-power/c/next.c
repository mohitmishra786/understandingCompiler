#include <stdint.h>

// ANCHOR: next
/* The first power of two that is at least x, for x from 1 to 2^31. */
uint32_t next_power(uint32_t x)
{
    x--;
    x |= x >> 1;
    x |= x >> 2;
    x |= x >> 4;
    x |= x >> 8;
    x |= x >> 16;
    return x + 1;
}
// ANCHOR_END: next

// ANCHOR: counted
uint32_t next_power_counted(uint32_t x)
{
    return x <= 1 ? 1 : (uint32_t)1 << (32 - __builtin_clz(x - 1));
}
// ANCHOR_END: counted
