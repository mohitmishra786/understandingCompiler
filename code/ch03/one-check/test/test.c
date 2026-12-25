#include "check.h"
#include <stdbool.h>
/* Calls matches_rs or matches_once_rs, which take slices. */
size_t matches_c(const int *, const int *, size_t, bool);

int main(void)
{
    static int a[100], b[100];
    for (int round = 0; round < 20000; round++) {
        size_t n = (size_t)random_below(101), want = 0;
        for (size_t i = 0; i < 100; i++) {
            a[i] = random_below(3);
            b[i] = random_below(3);
            want += i < n && a[i] == b[i];
        }
        CHECK_SAME(matches_c(a, b, n, false), want, n);
        CHECK_SAME(matches_c(a, b, n, true), want, n);
    }
    puts("ok");
}
