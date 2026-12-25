#include <stdint.h>

// ANCHOR: lowest
uint32_t only_lowest(uint32_t x)
{
    return x & -x;
}

uint32_t without_lowest(uint32_t x)
{
    return x & (x - 1);
}
// ANCHOR_END: lowest

// ANCHOR: power
int is_power_of_two(uint32_t x)
{
    return x != 0 && (x & (x - 1)) == 0;
}
// ANCHOR_END: power
