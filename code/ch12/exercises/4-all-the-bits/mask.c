#include <stdint.h>
/* Exercise 4: a number whose lowest `n` bits are 1, for n from 0 to 32. It is
 * wrong for one n. The C standard says that a shift by 32 or more has no
 * defined result for a number of 32 bits. */
uint32_t mask(int n)
{
    return ((uint32_t)1 << n) - 1;
}
