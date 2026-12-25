#include <stdint.h>

// ANCHOR: scale
void scale(uint32_t *p, long n, const uint32_t *k)
{
    for (long i = 0; i < n; i++)
        p[i] *= *k;
}
// ANCHOR_END: scale

// ANCHOR: promise
void scale_promise(uint32_t *restrict p, long n,
                   const uint32_t *restrict k)
{
    for (long i = 0; i < n; i++)
        p[i] *= *k;
}
// ANCHOR_END: promise
