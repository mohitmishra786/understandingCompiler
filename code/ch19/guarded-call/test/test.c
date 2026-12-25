#include "../c/guard.h"
#include "check.h"
int plain_rs(int cents), price_rs(int (*price)(int), int cents);
int plain_zig(int cents), price_zig(int (*price)(int), int cents);
int check_guard(int cents);

int main(void)
{
    static int cents[1000];
    for (int i = 0; i < 1000; i++)
        cents[i] = random_below(2000000) - 1000000;
    for (int n = 0; n < 1000; n += 1 + n / 9) {
        CHECK_SAME(total_guarded(cents, n, plain), total(cents, n, plain), n);
        CHECK_SAME(total_guarded(cents, n, reduced), total(cents, n, reduced), n);
        CHECK_SAME(price_rs(plain_rs, cents[n]), plain(cents[n]), n);
        CHECK_SAME(price_rs(reduced, cents[n]), reduced(cents[n]), n);
        CHECK_SAME(price_zig(plain_zig, cents[n]), plain(cents[n]), n);
        CHECK_SAME(price_zig(reduced, cents[n]), reduced(cents[n]), n);
        CHECK_SAME(check_guard(cents[n]), 1, n);
    }
    puts("ok");
}
