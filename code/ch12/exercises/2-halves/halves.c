#include <stdint.h>
/* Exercise 2: exchange the two halves of each number. The function reads
 * numbers of 32 bits through a pointer to 16 bits. That is forbidden, and it
 * works only by luck. Write it without a cast between pointer types. The
 * listing should not become longer. */
void exchange(uint32_t *x, int n)
{
    uint16_t *half = (uint16_t *)x;
    for (int i = 0; i < n; i++) {
        uint16_t low = half[2 * i];
        half[2 * i] = half[2 * i + 1];
        half[2 * i + 1] = low;
    }
}
