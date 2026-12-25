#include "check.h"
int largest_step(const int *, long), ref_largest_step(const int *, long);
int largest_step_rs(const int *, size_t), largest_step_zig(const int *, size_t);

int main(void)
{
    int a[100];
    for (int round = 0; round < 20000; round++) {
        int n = 1 + random_below(100);
        for (int i = 0; i < n; i++)
            a[i] = (int)random_u32() / 2;
        int want = ref_largest_step(a, n);
        CHECK_SAME(largest_step(a, n), want, n);
        CHECK_SAME(largest_step_rs(a, (size_t)n), want, n);
        CHECK_SAME(largest_step_zig(a, (size_t)n), want, n);
    }
    puts("ok");
}
