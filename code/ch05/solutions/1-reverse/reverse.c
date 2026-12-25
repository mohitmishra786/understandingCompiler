/* Exchange single bits, then pairs, then groups of four, then bytes, then
 * halves. Five steps are enough, because each one doubles the size of the
 * groups that are already in the right order. The order of the steps does not
 * matter.
 *
 * Common wrong answer: the same mask on both sides of the |. The mask selects
 * the lower one of each two groups. So it is applied before the shift to the
 * left and after the shift to the right. */
#include <stdint.h>

uint32_t reverse_bits(uint32_t x)
{
    x = (x & 0x55555555) << 1 | (x >> 1 & 0x55555555);
    x = (x & 0x33333333) << 2 | (x >> 2 & 0x33333333);
    x = (x & 0x0F0F0F0F) << 4 | (x >> 4 & 0x0F0F0F0F);
    x = (x & 0x00FF00FF) << 8 | (x >> 8 & 0x00FF00FF);
    return x << 16 | x >> 16;
}
