#include <stdint.h>

// ANCHOR: tenth
uint32_t tenth(uint32_t x)
{
    return x / 10;
}

uint32_t tenth_by_hand(uint32_t x)
{
    return (uint32_t)((uint64_t)x * 3435973837u >> 35);
}
// ANCHOR_END: tenth
