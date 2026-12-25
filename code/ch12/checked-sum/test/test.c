#include "check.h"
int sum(const int *, long), sum_rs(const int *, size_t);
int sum_zig(const int *, size_t), sum_wrap_zig(const int *, size_t);
_Bool sum_checked(const int *, long, int *), sum_wide(const int *, long, int *);
_Bool sum_checked_rs(const int *, size_t, int *);

int main(void)
{
    int x[50];
    for (int round = 0; round < 20000; round++) {
        long n = random_below(50), want = 0;
        int limit = round % 2 ? 1000 : INT_MAX, low = 0, a = 0, b = 0, c = 0;
        for (long i = 0; i < n; i++) {
            x[i] = random_below(limit), want += x[i];
            low |= want > INT_MAX;
        }
        CHECK_SAME(sum_checked(x, n, &a), !low, n);
        CHECK_SAME(sum_wide(x, n, &b), !low, n);
        CHECK_SAME(sum_checked_rs(x, (size_t)n, &c), !low, n);
        if (low) /* the plain sums have no meaning here */
            continue;
        CHECK_SAME(a, want, n);
        CHECK_SAME(b, want, n);
        CHECK_SAME(c, want, n);
        CHECK_SAME(sum(x, n), want, n);
        CHECK_SAME(sum_rs(x, (size_t)n), want, n);
        CHECK_SAME(sum_zig(x, (size_t)n), want, n);
        CHECK_SAME(sum_wrap_zig(x, (size_t)n), want, n);
    }
    puts("ok");
}
