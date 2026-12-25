#include "check.h"
#include <math.h>
typedef float product_fn(const float *, long);
product_fn product, ref_product, product_rs, product_zig;

int main(void)
{
    static float x[300];
    product_fn *others[] = {product, product_rs, product_zig};
    for (int round = 0; round < 3000; round++) {
        long n = random_below(301);
        for (int i = 0; i < 300; i++)
            x[i] = 0.9f + (float)random_below(200001) / 1000000;
        /* Another order gives another rounding error, so we allow a small one. */
        float want = ref_product(x, n);
        for (int k = 0; k < 3; k++)
            CHECK_SAME(fabsf(others[k](x, n) - want) <= 1e-4f * want, 1, n);
    }
    puts("ok");
}
