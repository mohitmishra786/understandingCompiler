#include "check.h"
float dot(const float *, const float *, long), ref_dot(const float *, const float *, long);
float dot_cpp(const float *, const float *, long);
float dot_rs(const float *, const float *, long), dot_zig(const float *, const float *, long);

int main(void)
{
    static float a[300], b[300];
    for (int round = 0; round < 3000; round++) {
        long n = random_below(301);
        /* Small whole numbers, so nothing is rounded. With other numbers the
         * last digit differs on Arm64, where a compiler may join the product and
         * the sum into one instruction that rounds once. */
        for (int i = 0; i < 300; i++) {
            a[i] = (float)(random_below(201) - 100);
            b[i] = (float)(random_below(201) - 100);
        }
        /* An empty sum is -0.0 in Rust and 0.0 elsewhere. The two are equal. */
        float want = ref_dot(a, b, n);
        float got[] = {dot(a, b, n), dot_cpp(a, b, n), dot_rs(a, b, n), dot_zig(a, b, n)};
        for (int k = 0; k < 4; k++)
            CHECK_SAME(got[k], want, n);
    }
    puts("ok");
}
