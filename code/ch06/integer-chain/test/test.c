#include "check.h"
typedef uint32_t mix_fn(const uint32_t *, long);
mix_fn mix, ref_mix, mix_four, ref_mix_four;

int main(void)
{
    static uint32_t x[100];
    for (int round = 0; round < 30000; round++) {
        long n = random_below(101);
        for (int i = 0; i < n; i++)
            x[i] = random_u32();
        uint32_t want = ref_mix(x, n);
        CHECK_SAME(mix(x, n), want, n);
        CHECK_SAME(mix_four(x, n), want, n);
        CHECK_SAME(ref_mix_four(x, n), want, n);
    }
    puts("ok");
}
