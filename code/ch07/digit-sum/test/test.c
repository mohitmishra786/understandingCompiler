#include "check.h"
unsigned digit_sum(unsigned), digit_sum_from(unsigned, unsigned);
float weight(const float *, int), ref_weight(const float *, int);

int main(void)
{
    float x[50];
    for (int i = 0; i < CHECK_RANDOM; i++) {
        unsigned n = check_input(i), want = 0;
        for (unsigned rest = n; rest; rest /= 10)
            want += rest % 10;
        CHECK_SAME(digit_sum(n), want, n);
        CHECK_SAME(digit_sum_from(n, 0), want, n);
    }
    for (int i = 0; i < 20000; i++) {
        int n = random_below(51);
        for (int k = 0; k < 50; k++)
            x[k] = (float)random_u32() / 3;
        float got = weight(x, n), want = ref_weight(x, n);
        CHECK_BYTES(&got, &want, sizeof got, n);
    }
    puts("ok");
}
