/* Take 0101 1100. The lowest group of ones is 111. Adding the lowest one gives
 * 0110 0000: the group is gone, and one of it has moved to the next free place.
 * The other two have to come back, at the very bottom, because the result
 * should be as small as possible: 0110 0011.
 *
 * x ^ raised has a one at each place that changed: the group and the place
 * above it, here 0011 1100, which is one more than the size of the group. We
 * need one less than the size, so two of these ones have to go, and the rest
 * must move down to bit 0. A division by the lowest one moves it down, and a
 * shift by 2 drops two.
 *
 * Common wrong answer: a shift by 1. It puts one too many at the bottom. */
#include <stdint.h>

uint32_t next_with_same_count(uint32_t x)
{
    uint32_t lowest = x & -x, raised = x + lowest;
    return raised | (x ^ raised) / lowest >> 2;
}
