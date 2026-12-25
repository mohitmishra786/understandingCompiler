#include "check.h"
int digits_c(unsigned), digits_cpp(unsigned), digits_rs(unsigned), digits_zig(unsigned);
void naive(int), used(int), hidden(int), hidden_cpp(int), hidden_rs(int), hidden_zig(int);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        unsigned n = (unsigned)random_u64() >> random_below(32);
        char text[16];
        int want = snprintf(text, sizeof text, "%u", n);
        CHECK_SAME(digits_c(n), want, n);
        CHECK_SAME(digits_cpp(n), want, n);
        CHECK_SAME(digits_rs(n), want, n);
        CHECK_SAME(digits_zig(n), want, n);
    }
    naive(10), used(10), hidden(10), hidden_cpp(10), hidden_rs(10), hidden_zig(10);
    puts("ok");
}
