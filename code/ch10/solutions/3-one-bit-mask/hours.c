/* 1 is a mask with a single bit, and it keeps only the last bit of the hours.
 * The negative of 1 has all bits set, and the negative of 0 is 0. */
#include <stdint.h>

uint32_t marked_hours(const uint32_t *hours, const uint8_t *marked, int n)
{
    uint32_t total = 0;
    for (int i = 0; i < n; i++) {
        uint32_t mask = -(uint32_t)marked[i]; /* no bits or all of them */
        total += hours[i] & mask;
    }
    return total;
}
