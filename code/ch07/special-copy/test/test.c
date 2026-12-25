#include "check.h"
typedef long sum(const int *, long);
sum sum_all, sum_every_third, ref_sum_all, ref_sum_every_third;

int main(void)
{
    int x[70];
    for (int i = 0; i < 50000; i++) {
        long n = random_below(71);
        for (int k = 0; k < 70; k++)
            x[k] = (int)check_input(random_below(3 * CHECK_EDGES));
        CHECK_SAME(sum_all(x, n), ref_sum_all(x, n), n);
        CHECK_SAME(sum_every_third(x, n), ref_sum_every_third(x, n), n);
    }
    puts("ok");
}
