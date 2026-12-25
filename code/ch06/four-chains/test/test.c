#include "check.h"
#include <math.h>
typedef float product_fn(const float *, long);
product_fn four_chains, ref_four_chains, one_chain, ref_one_chain;

int main(void)
{
    static float x[400];
    for (int round = 0; round < 3000; round++) {
        long n = 4 * random_below(101);
        for (int i = 0; i < 400; i++)
            x[i] = 0.9f + (float)random_below(200001) / 1000000;
        float four = four_chains(x, n), one = one_chain(x, n);
        float want4 = ref_four_chains(x, n), want1 = ref_one_chain(x, n);
        CHECK_BYTES(&four, &want4, sizeof four, n);
        CHECK_BYTES(&one, &want1, sizeof one, n);
        /* The last bits may differ between the two orders, but not more. */
        CHECK_SAME(fabsf(four - one) <= 1e-4f * one, 1, n);
    }
    puts("ok");
}
