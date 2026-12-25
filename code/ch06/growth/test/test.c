#include "check.h"
typedef float growth_fn(const float *, long);
growth_fn growth, ref_growth, growth_cpp, growth_rs, growth_zig;

int main(void)
{
    static float factor[300];
    growth_fn *others[] = {growth, growth_cpp, growth_rs, growth_zig};
    for (int round = 0; round < 3000; round++) {
        long n = random_below(301);
        for (int i = 0; i < 300; i++)
            factor[i] = 0.9f + (float)random_below(200001) / 1000000;
        /* All of them multiply in the order of the source, so every bit agrees. */
        float want = ref_growth(factor, n);
        for (int k = 0; k < 4; k++) {
            float got = others[k](factor, n);
            CHECK_BYTES(&got, &want, sizeof got, n);
        }
    }
    puts("ok");
}
