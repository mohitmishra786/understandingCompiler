#include "check.h"
long sum_for(const int *, long), ref_sum_for(const int *, long);
long sum_while(const int *, long), sum_walk(const int *, long), sum_do(const int *, long);

int main(void)
{
    static int a[100];
    for (int round = 0; round < 20000; round++) {
        long n = random_below(101);
        for (int i = 0; i < 100; i++)
            a[i] = (int)random_u32();
        long want = ref_sum_for(a, n);
        CHECK_SAME(sum_for(a, n), want, n);
        CHECK_SAME(sum_while(a, n), want, n);
        CHECK_SAME(sum_walk(a, n), want, n);
        if (n > 0)
            CHECK_SAME(sum_do(a, n), want, n);
    }
    puts("ok");
}
