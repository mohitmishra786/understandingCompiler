/* Exercise 3: the average of two numbers, rounded down, without a wider type.
 * This attempt is wrong when the sum needs 33 bits. Think of a + b as an
 * addition on paper: which bits do both numbers have, and which has only one
 * of them? */
#include <stdint.h>

uint32_t average(uint32_t a, uint32_t b)
{
    return (a + b) / 2;
}
