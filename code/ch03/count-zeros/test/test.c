#include "check.h"
long count_zeros(const int *, long), ref_count_zeros(const int *, long), count_zeros_cpp(const int *, long);
long count_zeros_rs(const int *, long), count_zeros_zig(const int *, long);

int main(void)
{
    static int a[300];
    for (int round = 0; round < 10000; round++) {
        long n = random_below(301);
        for (int i = 0; i < 300; i++)
            a[i] = random_below(3) - 1;
        long want = ref_count_zeros(a, n);
        CHECK_SAME(count_zeros(a, n), want, n);
        CHECK_SAME(count_zeros_cpp(a, n), want, n);
        CHECK_SAME(count_zeros_rs(a, n), want, n);
        CHECK_SAME(count_zeros_zig(a, n), want, n);
    }
    puts("ok");
}
