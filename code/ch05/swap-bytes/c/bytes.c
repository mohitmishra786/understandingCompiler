#include <stdint.h>

// ANCHOR: load
/* A number in a file or a network packet, highest byte first. */
uint32_t load_big(const uint8_t *p)
{
    return (uint32_t)p[0] << 24 | (uint32_t)p[1] << 16 |
           (uint32_t)p[2] << 8 | p[3];
}
// ANCHOR_END: load

// ANCHOR: little
uint32_t load_little(const uint8_t *p)
{
    return (uint32_t)p[3] << 24 | (uint32_t)p[2] << 16 |
           (uint32_t)p[1] << 8 | p[0];
}
// ANCHOR_END: little

// ANCHOR: loop
uint32_t load_big_loop(const uint8_t *p)
{
    uint32_t x = 0;
    for (int i = 0; i < 4; i++)
        x = x << 8 | p[i];
    return x;
}
// ANCHOR_END: loop
