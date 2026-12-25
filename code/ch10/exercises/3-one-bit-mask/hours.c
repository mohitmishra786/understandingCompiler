/* Exercise 3: add up the hours of all days that are marked. The function has no
 * jump for the marks, as in section 10.9. But its results are far too small.
 * Look at the mask. */
#include <stdint.h>

uint32_t marked_hours(const uint32_t *hours, const uint8_t *marked, int n)
{
    uint32_t total = 0;
    for (int i = 0; i < n; i++) {
        uint32_t mask = marked[i]; /* 0 or 1 */
        total += hours[i] & mask;
    }
    return total;
}
