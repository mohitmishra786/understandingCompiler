#include <stdint.h>

// ANCHOR: stir
static uint32_t stir(uint32_t h, uint32_t x)
{
    h ^= x * 0x9E3779B1u;
    h = (h << 13 | h >> 19) * 5 + 0xE6546B64u;
    h ^= h >> 16;
    h *= 0x85EBCA6Bu;
    return h ^ h >> 13;
}
// ANCHOR_END: stir

// ANCHOR: point
static uint32_t point_key(uint32_t x, uint32_t y, uint32_t z)
{
    return stir(stir(stir(1, x), y), z);
}

uint32_t line_key(const uint32_t from[3], const uint32_t to[3])
{
    return point_key(from[0], from[1], from[2]) ^
           point_key(to[0], to[1], to[2]) >> 1;
}
// ANCHOR_END: point
