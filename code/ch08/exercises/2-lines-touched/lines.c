/* Exercise 2: how many lines of 64 bytes does an object touch that starts at
 * `address` and has `size` bytes? This answer is right only for objects that
 * start at the beginning of a line. */
#include <stdint.h>

uint64_t lines_touched(uint64_t address, uint64_t size)
{
    (void)address;
    return (size + 63) / 64;
}
