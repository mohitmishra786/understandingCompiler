#include "check.h"
float product_of(const float *, long), ref_product_of(const float *, long);
void scale_all(float *, long, float), ref_scale_all(float *, long, float);

int main(void)
{
    static float a[200], b[200];
    for (int round = 0; round < 5000; round++) {
        long n = random_below(201);
        for (int i = 0; i < 200; i++)
            a[i] = b[i] = (float)random_below(2000) / 1000.0f;
        float got = product_of(a, n), want = ref_product_of(a, n);
        CHECK_BYTES(&got, &want, sizeof got, n);
        float factor = (float)random_below(100) / 9.0f;
        scale_all(a, n, factor);
        ref_scale_all(b, n, factor);
        CHECK_BYTES(a, b, sizeof a, n);
    }
    puts("ok");
}
