#include <stdint.h>

// ANCHOR: clamp
uint8_t clamp_byte(int x)
{
    return (uint8_t)(x < 0 ? 0 : x > 255 ? 255 : x);
}

uint8_t clamp_with_bits(int x)
{
    if (x & ~255)        /* outside of 0 to 255? */
        x = ~x >> 31;    /* negative: 0, too large: all ones */
    return (uint8_t)x;
}
// ANCHOR_END: clamp
