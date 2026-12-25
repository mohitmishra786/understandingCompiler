#include "check.h"
#include "../c/customers.h"
long ref_count_rich(const struct customer *, long, int), ref_count_rich_split(const struct customer_hot *, long, int);

int main(void)
{
    static struct customer whole[64];
    static struct customer_hot hot[64];
    CHECK_SAME(sizeof whole[0], 128, 0);
    CHECK_SAME(sizeof hot[0], 8, 0);
    for (int round = 0; round < 20000; round++) {
        long n = random_below(65), want = 0;
        int limit = (int)random_u32();
        for (int i = 0; i < n; i++) {
            whole[i].points = hot[i].points = (int)random_u32();
            want += whole[i].points >= limit;
        }
        CHECK_SAME(count_rich(whole, n, limit), want, n);
        CHECK_SAME(ref_count_rich(whole, n, limit), want, n);
        CHECK_SAME(count_rich_split(hot, n, limit), want, n);
        CHECK_SAME(ref_count_rich_split(hot, n, limit), want, n);
    }
    puts("ok");
}
