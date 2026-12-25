/* Exercise 1: turn the 32 bits around, so that bit 0 becomes bit 31. No loop
 * is allowed. This attempt exchanges only the neighbors. Go on with pairs,
 * groups of four, and so on. */
#include <stdint.h>

uint32_t reverse_bits(uint32_t x)
{
    x = (x & 0x55555555) << 1 | (x >> 1 & 0x55555555);
    return x;
}
