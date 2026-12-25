/* Exercise 2: x / 11 for numbers of 8 bits, with one multiplication and one
 * shift. Find the two numbers on paper. This attempt has a shift of 8 and the
 * multiplier 24, and it fails for the first time at 32. */
#include <stdint.h>

unsigned eleventh(uint8_t x)
{
    return x * 24u >> 8;
}
