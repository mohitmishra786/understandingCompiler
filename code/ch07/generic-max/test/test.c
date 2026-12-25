#include "check.h"
int largest_int(const int *, long), largest_int_rs(const int *, size_t), largest_int_zig(const int *, size_t);
double largest_double(const double *, long), largest_double_rs(const double *, size_t);
double largest_double_zig(const double *, size_t);

int main(void)
{
    int x[40];
    double d[40];
    for (int i = 0; i < 50000; i++) {
        int n = 1 + random_below(40), want = INT_MIN;
        for (int k = 0; k < n; k++) {
            x[k] = (int)check_input(random_below(3 * CHECK_EDGES));
            d[k] = x[k] / 8.0;
            want = x[k] > want ? x[k] : want;
        }
        CHECK_SAME(largest_int(x, n), want, n);
        CHECK_SAME(largest_int_rs(x, (size_t)n), want, n);
        CHECK_SAME(largest_int_zig(x, (size_t)n), want, n);
        CHECK_SAME(8 * largest_double(d, n), want, n);
        CHECK_SAME(8 * largest_double_rs(d, (size_t)n), want, n);
        CHECK_SAME(8 * largest_double_zig(d, (size_t)n), want, n);
    }
    puts("ok");
}
