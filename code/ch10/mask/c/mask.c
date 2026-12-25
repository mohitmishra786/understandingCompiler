#include <stdint.h>

// ANCHOR: mask
uint32_t choose(uint32_t yes, uint32_t a, uint32_t b) /* yes: 0 or 1 */
{
    uint32_t mask = -yes; /* no bits or all of them */
    return (a & mask) | (b & ~mask);
}
// ANCHOR_END: mask
