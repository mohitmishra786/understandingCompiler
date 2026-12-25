#include <stdint.h>

// ANCHOR: mix
/* A simple key for a list of numbers. */
uint32_t mix(const uint32_t *x, long n)
{
    uint32_t key = 1;
    for (long i = 0; i < n; i++)
        key *= x[i] | 1;
    return key;
}
// ANCHOR_END: mix

// ANCHOR: four
uint32_t mix_four(const uint32_t *x, long n)
{
    uint32_t a = 1, b = 1, c = 1, d = 1;
    long i = 0;
    for (; i + 4 <= n; i += 4) {
        a *= x[i] | 1;
        b *= x[i + 1] | 1;
        c *= x[i + 2] | 1;
        d *= x[i + 3] | 1;
    }
    for (; i < n; i++)
        a *= x[i] | 1;
    return a * b * c * d;
}
// ANCHOR_END: four
