#include <stdint.h>

// ANCHOR: broken
struct divider { uint32_t multiplier; int shift; };

/* For divisors from 2 to 2^31. The quotients are wrong. */
struct divider make_divider(uint32_t divisor)
{
    int bits = 32 - __builtin_clz(divisor - 1); /* 2^bits >= divisor */
    uint64_t m = (((uint64_t)1 << (32 + bits)) + divisor - 1) / divisor;
    struct divider d = {(uint32_t)m, bits};
    return d;
}

uint32_t divide(uint32_t x, struct divider d)
{
    return (uint32_t)((uint64_t)x * d.multiplier >> 32) >> d.shift;
}
// ANCHOR_END: broken

// ANCHOR: fixed
/* The highest of the 33 bits is always 1 and is not stored. */
uint32_t divide_fixed(uint32_t x, struct divider d)
{
    uint32_t part = (uint32_t)((uint64_t)x * d.multiplier >> 32);
    return ((x - part) / 2 + part) >> (d.shift - 1);
}
// ANCHOR_END: fixed
