#include <stdbool.h>
#include <stdint.h>

// ANCHOR: five
bool fits_five(uint32_t x)
{
    return x % 5 == 0;
}

bool fits_five_by_hand(uint32_t x)
{
    return x * 3435973837u <= 858993459u;
}
// ANCHOR_END: five
