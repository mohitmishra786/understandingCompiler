/* Exercise 2: put `value` into `width` bits of x, starting at bit `place`. All
 * other bits stay as they are. width is from 1 to 32, and place + width is at
 * most 32. If value is too large for the field, its upper bits are dropped.
 * This attempt forgets what was in the field before. */
#include <stdint.h>

uint32_t insert(uint32_t x, uint32_t value, int place, int width)
{
    (void)width;
    return x | value << place;
}
