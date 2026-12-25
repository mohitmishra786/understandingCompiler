#include <stdint.h>

// ANCHOR: reset
void reset(int32_t *restrict a, int32_t *restrict b,
           const int32_t *restrict x, long n)
{
    for (long i = 0; i < n; i++) {
        a[i] = 0;
        b[i] = x[i];
    }
}
// ANCHOR_END: reset

// ANCHOR: mixed
void mixed(uint32_t *restrict a, uint32_t *restrict r,
           const uint32_t *restrict x, long n)
{
    for (long i = 1; i < n; i++) {
        a[i] = x[i] + 7;
        r[i] = r[i - 1] * 3 + 1;
    }
}
// ANCHOR_END: mixed
