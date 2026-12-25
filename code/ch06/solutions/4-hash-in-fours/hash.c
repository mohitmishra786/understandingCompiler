/* Four rounds of the plain loop, written in one line:
 *
 *     (((h * 31 + a) * 31 + b) * 31 + c) * 31 + d
 *       =  h * 31^4  +  a * 31^3  +  b * 31^2  +  c * 31  +  d
 *
 * h meets one product in place of four. The other three products belong to the
 * new bytes and do not wait for h. The numbers go around the circle of 32 bits
 * in both forms, so the lower 32 bits are equal.
 *
 * Common wrong answer: 31 * 4 in place of 31^4. */
#include <stdint.h>

uint32_t hash(const uint8_t *s, long n)
{
    const uint32_t p2 = 31 * 31, p3 = p2 * 31, p4 = p3 * 31;
    uint32_t h = 0;
    long i = 0;
    for (; i + 4 <= n; i += 4)
        h = h * p4 + (s[i] * p3 + s[i + 1] * p2 + s[i + 2] * 31u + s[i + 3]);
    for (; i < n; i++)
        h = h * 31 + s[i];
    return h;
}
