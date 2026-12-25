#include "check.h"
float dot_cpp(const float *, const float *, long), ref_dot_cpp(const float *, const float *, long);
float dot_rs(const float *, const float *, size_t), dot_zig(const float *, const float *, size_t);

int main(void)
{
    for (int round = 0; round < 20000; round++) {
        float a[80], b[80], want = 0;
        long n = round % 11 * 8;
        for (int i = 0; i < 80; i++) { /* small whole numbers, so nothing is rounded */
            a[i] = (float)random_below(100), b[i] = (float)random_below(100);
            want += i < n ? a[i] * b[i] : 0;
        }
        CHECK_SAME(dot_cpp(a, b, n), want, n);
        CHECK_SAME(ref_dot_cpp(a, b, n), want, n);
        CHECK_SAME(dot_rs(a, b, (size_t)n), want, n);
        CHECK_SAME(dot_zig(a, b, (size_t)n), want, n);
    }
    puts("ok");
}
