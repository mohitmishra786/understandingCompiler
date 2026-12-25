/* Exercise 5: the next larger number with the same number of ones. After
 * 0110 comes 1001, after 1001 comes 1010. x is not 0, and the result fits into
 * 32 bits. Repeated calls visit every set of k things out of n.
 *
 * This attempt adds the lowest one to x. That carries the lowest group of ones
 * into the next free place, which is a good start, but some ones are lost. */
#include <stdint.h>

uint32_t next_with_same_count(uint32_t x)
{
    return x + (x & -x);
}
