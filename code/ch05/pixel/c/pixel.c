#include <stdint.h>

// ANCHOR: pixel
/* A pixel of 16 bits: 5 for red, 6 for green, 5 for blue. */
unsigned green(uint16_t pixel)
{
    return pixel >> 5 & 63;
}

uint16_t with_green(uint16_t pixel, unsigned value)
{
    return (uint16_t)((pixel & ~(63u << 5)) | (value & 63) << 5);
}
// ANCHOR_END: pixel
