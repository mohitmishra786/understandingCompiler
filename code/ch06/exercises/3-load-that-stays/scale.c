/* Exercise 3: every element is multiplied by *k. Somebody has moved the load
 * out of the loop by hand. That is wrong if k points into the array, because
 * then the factor changes on the way. Repair it, but load *k only when it may
 * have changed. */
#include <stdint.h>

void scale(uint32_t *p, long n, const uint32_t *k)
{
    uint32_t factor = *k;
    for (long i = 0; i < n; i++)
        p[i] *= factor;
}
