#include <stdint.h>

// ANCHOR: rotate
uint32_t rotate(uint32_t x, unsigned places)
{
    return x << (places & 31) | x >> (-places & 31);
}

uint32_t rotate_7(uint32_t x)
{
    return x << 7 | x >> 25;
}
// ANCHOR_END: rotate

// ANCHOR: plus
uint32_t rotate_7_xor(uint32_t x)
{
    return (x << 7) ^ (x >> 25);
}

uint32_t almost(uint32_t x)
{
    return x << 7 | x >> 24;
}
// ANCHOR_END: plus
