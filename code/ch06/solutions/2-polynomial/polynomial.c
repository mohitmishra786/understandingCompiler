/* A pair holds two neighboring powers, so the next pair is worth x^2 more, and
 * the next group of four x^4 more. The powers come from two more products,
 * which run beside the others:
 *
 *     first   the four pairs, and x^2
 *     second  two groups of four, and x^4
 *     third   both groups together
 *
 * That is nine products in place of seven, and a longest path of three. With 3
 * cycles for a product the chain shrinks from 21 cycles to 9, without the
 * additions.
 *
 * Common wrong answer: multiplying with x again when the pairs are joined. */
#include <stdint.h>

uint32_t polynomial(const uint32_t c[8], uint32_t x)
{
    uint32_t p01 = c[0] + c[1] * x, p23 = c[2] + c[3] * x;
    uint32_t p45 = c[4] + c[5] * x, p67 = c[6] + c[7] * x;
    uint32_t x2 = x * x, x4 = x2 * x2;
    return (p01 + p23 * x2) + (p45 + p67 * x2) * x4;
}
