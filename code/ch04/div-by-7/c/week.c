#include <stdint.h>

// ANCHOR: weeks
uint32_t weeks(uint32_t days)
{
    return days / 7;
}
// ANCHOR_END: weeks

// ANCHOR: byhand
uint32_t weeks_by_hand(uint32_t days)
{
    uint32_t part = (uint32_t)((uint64_t)days * 613566757 >> 32);
    return ((days - part) / 2 + part) >> 2;
}
// ANCHOR_END: byhand
