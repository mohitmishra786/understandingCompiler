/* Build a mask with `width` ones, move it to its place, clear these bits in x,
 * and put the value there, cut by the same mask.
 *
 * A mask with n ones is usually written as (1 << n) - 1. For a width of 32
 * this shifts by 32, which C does not define and which gives 0 on x86-64.
 * Shifting a number full of ones to the right by 32 - n works from 1 to 32.
 *
 * Common wrong answer: the mask with (1u << width) - 1. It passes every test
 * except the one with the full width. */
#include <stdint.h>

uint32_t insert(uint32_t x, uint32_t value, int place, int width)
{
    uint32_t mask = UINT32_MAX >> (32 - width) << place;
    return (x & ~mask) | (value << place & mask);
}
