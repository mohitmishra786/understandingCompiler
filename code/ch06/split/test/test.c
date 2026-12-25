#include "check.h"
typedef void reset_fn(int32_t *restrict, int32_t *restrict,
                      const int32_t *restrict, long);
typedef void mixed_fn(uint32_t *restrict, uint32_t *restrict,
                      const uint32_t *restrict, long);
reset_fn reset, ref_reset;
mixed_fn mixed, ref_mixed;

int main(void)
{
    uint32_t x[40], a[40], b[40], want_a[40], want_b[40];
    for (int round = 0; round < 20000; round++) {
        long n = random_below(41);
        for (int i = 0; i < 40; i++) {
            x[i] = random_u32();
            a[i] = want_a[i] = random_u32();
            b[i] = want_b[i] = random_u32();
        }
        mixed(a, b, x, n);
        ref_mixed(want_a, want_b, x, n);
        CHECK_BYTES(a, want_a, sizeof a, n);
        CHECK_BYTES(b, want_b, sizeof b, n);
        reset((int32_t *)a, (int32_t *)b, (int32_t *)x, n);
        ref_reset((int32_t *)want_a, (int32_t *)want_b, (int32_t *)x, n);
        CHECK_BYTES(a, want_a, sizeof a, n);
        CHECK_BYTES(b, want_b, sizeof b, n);
    }
    puts("ok");
}
