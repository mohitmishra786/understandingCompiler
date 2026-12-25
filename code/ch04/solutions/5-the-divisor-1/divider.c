/* The multiplier is 2^32 plus the stored part, for every divisor.
 *
 * For the divisor 1, bits is 0 and the total shift is 32. The multiplier is
 * 2^32 exactly, so the stored part is 0 and x itself is the result. There is
 * no shift left over, and the division by 2 in the middle must not happen. So
 * its shift becomes a field of its own: 0 for the divisor 1, and 1 otherwise.
 *
 * For divisors above 2^31, bits is 32 and 2^64 does not fit into 64 bits. The
 * stored part is (2^64 - 2^32 * divisor) / divisor, rounded up, and
 * 2^64 - 2^32 * divisor fits.
 *
 * Common wrong answer: an `if` for the divisor 1 in `divide_by`. It works, but
 * then every division pays for a case that hardly ever happens. */
#include <stdint.h>

struct divider { uint32_t multiplier; int half, shift; };

static struct divider make_divider(uint32_t divisor)
{
    int bits = divisor > 1 ? 32 - __builtin_clz(divisor - 1) : 0;
    uint64_t above = ((uint64_t)1 << bits) - divisor; /* 2^bits - divisor */
    uint64_t stored = ((above << 32) + divisor - 1) / divisor;
    struct divider d = {(uint32_t)stored, bits > 0, bits > 0 ? bits - 1 : 0};
    return d;
}

static uint32_t divide_by(uint32_t x, struct divider d)
{
    uint32_t part = (uint32_t)((uint64_t)x * d.multiplier >> 32);
    return (((x - part) >> d.half) + part) >> d.shift;
}

uint32_t quotient(uint32_t x, uint32_t divisor)
{
    return divide_by(x, make_divider(divisor));
}
