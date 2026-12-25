/* x & -x keeps the lowest one. If it is bit n, this number is 2 to the power
 * of n, and one less is a number with n ones. For x = 0 the subtraction leads
 * from 0 to a number full of ones, and the count is 32, as demanded.
 *
 * ~x & (x - 1) gives the same mask with the same number of operations.
 *
 * Common wrong answer: x - 1 without x & -x. The ones above the lowest one are
 * then counted as well. */
#include <stdint.h>

int place_of_lowest(uint32_t x)
{
    return __builtin_popcount((x & -x) - 1);
}
