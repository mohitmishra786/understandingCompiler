#include <stdint.h>

// ANCHOR: seventh
unsigned seventh(uint8_t x)
{
    return x * 293u >> 11;
}

unsigned divided(uint8_t x)
{
    return x / 7;
}
// ANCHOR_END: seventh
