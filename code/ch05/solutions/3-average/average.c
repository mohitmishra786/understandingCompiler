/* A bit that both numbers have counts twice in the sum, so it counts once in
 * the average: a & b. A bit that only one of them has counts once in the sum
 * and one half in the average: (a ^ b) >> 1. Neither part is larger than the
 * average, so nothing is lost.
 *
 * The form of section 4.8, a + (b - a) / 2, works too if a is the smaller one.
 *
 * Common wrong answer: a / 2 + b / 2. It is one too small if both are odd. */
#include <stdint.h>

uint32_t average(uint32_t a, uint32_t b)
{
    return (a & b) + ((a ^ b) >> 1);
}
