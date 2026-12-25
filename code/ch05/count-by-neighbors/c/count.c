#include <stdint.h>

// ANCHOR: count8
unsigned count_ones_8(uint8_t x)
{
    unsigned pairs = (x & 0x55u) + (x >> 1 & 0x55u);
    unsigned fours = (pairs & 0x33) + (pairs >> 2 & 0x33);
    return (fours & 0x0F) + (fours >> 4);
}
// ANCHOR_END: count8

// ANCHOR: count32
unsigned count_ones(uint32_t x)
{
    x = x - (x >> 1 & 0x55555555);
    x = (x & 0x33333333) + (x >> 2 & 0x33333333);
    x = (x + (x >> 4)) & 0x0F0F0F0F;
    return x * 0x01010101 >> 24;
}
// ANCHOR_END: count32
