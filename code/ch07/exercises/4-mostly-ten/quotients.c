/* Exercise 4: nearly all calls of this function divide by 10, and a few by
 * something else. The compiler does not know that, and writes a division
 * for each element. Change the function so that the common case has no
 * division instruction. Write the loop only once. */
#include <stdint.h>

uint32_t quotients(const uint32_t *x, long n, uint32_t d)
{
    uint32_t total = 0;
    for (long i = 0; i < n; i++)
        total += x[i] / d;
    return total;
}
