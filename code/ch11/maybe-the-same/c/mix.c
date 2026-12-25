#include <stdint.h>

// ANCHOR: mix
void mix(uint8_t *out, const uint8_t *a, const uint8_t *b, long n)
{
    for (long i = 0; i < n; i++)
        out[i] = (uint8_t)((a[i] + b[i] + 1) / 2);
}
// ANCHOR_END: mix

// ANCHOR: promise
void mix_apart(uint8_t *restrict out, const uint8_t *a,
               const uint8_t *b, long n)
{
    for (long i = 0; i < n; i++)
        out[i] = (uint8_t)((a[i] + b[i] + 1) / 2);
}
// ANCHOR_END: promise
