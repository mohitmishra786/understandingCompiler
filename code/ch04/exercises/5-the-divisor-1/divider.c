/* Exercise 5: the repaired divider of the chapter works for divisors from 2
 * to 2^31. Make it work for the divisor 1 and for those above 2^31 as well.
 * You may add fields to the struct. `divide_by` must not divide. */
#include <stdint.h>

struct divider { uint32_t multiplier; int shift; };

static struct divider make_divider(uint32_t divisor)
{
    int bits = divisor > 1 ? 32 - __builtin_clz(divisor - 1) : 1;
    uint64_t m = (((uint64_t)1 << (32 + bits) % 64) + divisor - 1) / divisor;
    struct divider d = {(uint32_t)m, bits};
    return d;
}

static uint32_t divide_by(uint32_t x, struct divider d)
{
    uint32_t part = (uint32_t)((uint64_t)x * d.multiplier >> 32);
    return ((x - part) / 2 + part) >> (d.shift - 1);
}

uint32_t quotient(uint32_t x, uint32_t divisor)
{
    return divide_by(x, make_divider(divisor));
}
