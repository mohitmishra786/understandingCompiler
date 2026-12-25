#include <stdint.h>

// ANCHOR: both
/* 1 if an odd number of bits is set. The table holds the answer for
 * every number of 16 bits. */
extern uint8_t parity_table[65536];

int parity_by_table(uint32_t x)
{
    return parity_table[(uint16_t)(x ^ (x >> 16))];
}

int parity_by_folding(uint32_t x)
{
    x ^= x >> 16;
    x ^= x >> 8;
    x ^= x >> 4;
    return (0x6996 >> (x & 15)) & 1;
}
// ANCHOR_END: both
