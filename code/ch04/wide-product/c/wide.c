#include <stdint.h>

// ANCHOR: wide
int64_t wide(int32_t a, int32_t b)
{
    return (int64_t)a * b;
}

int64_t too_late(int32_t a, int32_t b)
{
    return (uint32_t)a * (uint32_t)b;
}
// ANCHOR_END: wide

// ANCHOR: high
uint64_t high_half(uint64_t a, uint64_t b)
{
    return (uint64_t)((unsigned __int128)a * b >> 64);
}
// ANCHOR_END: high
