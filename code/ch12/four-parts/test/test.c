#include "check.h"
struct order { int part[4], paid; };
int total(const struct order *, int), used(const struct order *, int);
int used_checked(const struct order *, int), total_rs(const struct order *, size_t);

int main(void)
{
    struct order o = {{100, 0, 3, 4000}, 1};
    int sum[] = {0, 100, 100, 103, 4103}, count[] = {0, 1, 1, 2, 3};
    for (int n = 0; n <= 4; n++) {
        CHECK_SAME(total(&o, n), sum[n], n);
        CHECK_SAME(total_rs(&o, (size_t)n), sum[n], n);
        CHECK_SAME(used(&o, n), count[n], n);
        CHECK_SAME(used_checked(&o, n), count[n], n);
    }
    CHECK_SAME(used_checked(&o, 5), -1, 5);
    puts("ok");
}
