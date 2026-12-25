/* Exercise 2: c[0] + c[1] x + c[2] x^2 + ... + c[7] x^7, in 32 bits.
 *
 * The usual way needs 7 products, and each waits for the one before:
 *
 *     r = c[7]; r = r * x + c[6]; r = r * x + c[5]; ... r = r * x + c[0];
 *
 * Do it with a longest path of three products. Pair the neighbors first:
 * c[0] + c[1] x, c[2] + c[3] x and so on do not need each other. This attempt
 * has the pairs, and puts them together in a wrong way. */
#include <stdint.h>

uint32_t polynomial(const uint32_t c[8], uint32_t x)
{
    uint32_t p01 = c[0] + c[1] * x, p23 = c[2] + c[3] * x;
    uint32_t p45 = c[4] + c[5] * x, p67 = c[6] + c[7] * x;
    return (p01 + p23 * x) + (p45 + p67 * x) * x;
}
