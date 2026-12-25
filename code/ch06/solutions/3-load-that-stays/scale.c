/* The factor changes in one round only: the one that writes to the address k.
 * After that round it has to be loaded again, and at no other time. Two
 * addresses may always be compared with ==.
 *
 * Common wrong answer: comparing k with p and p + n in front of the loop, and
 * then using the slow loop for everything. It is correct, but it loads the
 * factor in every round even though it changes once. */
#include <stdint.h>

void scale(uint32_t *p, long n, const uint32_t *k)
{
    uint32_t factor = *k;
    for (long i = 0; i < n; i++) {
        p[i] *= factor;
        if (&p[i] == k)
            factor = *k;
    }
}
