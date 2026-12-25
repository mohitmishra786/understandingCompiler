#include <stdint.h>

// ANCHOR: builtin
int ones(uint32_t x)
{
    return __builtin_popcount(x);
}
// ANCHOR_END: builtin

// ANCHOR: loop
int ones_loop(uint32_t x)
{
    int count = 0;
    while (x != 0) {
        x &= x - 1;
        count++;
    }
    return count;
}
// ANCHOR_END: loop

// ANCHOR: neighbors
int ones_neighbors(uint32_t x)
{
    x = x - (x >> 1 & 0x55555555);
    x = (x & 0x33333333) + (x >> 2 & 0x33333333);
    x = (x + (x >> 4)) & 0x0F0F0F0F;
    return (int)(x * 0x01010101 >> 24);
}
// ANCHOR_END: neighbors
