#include <stdint.h>

// ANCHOR: fade
void fade(uint32_t *p, long n, uint32_t x)
{
    for (long i = 0; i < n; i++)
        p[i] = p[i] * (x * x + 2 * x + 1);
}
// ANCHOR_END: fade

// ANCHOR: share
/* Everybody who has something gets an equal part of a gift. */
void share(uint32_t *p, long n, uint32_t gift, uint32_t parts)
{
    for (long i = 0; i < n; i++)
        if (p[i] > 0)
            p[i] += gift / parts;
}
// ANCHOR_END: share
