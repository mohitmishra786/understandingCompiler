/* Exercise 4: the number of the lowest bit that is one, or 32 if there is none.
 * You have a function that counts ones and may not use a loop. This attempt
 * counts the ones of the lowest one, which is always 1. What would you have to
 * count? */
#include <stdint.h>

int place_of_lowest(uint32_t x)
{
    return __builtin_popcount(x & -x);
}
