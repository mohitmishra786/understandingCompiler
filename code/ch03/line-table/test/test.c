#include "check.h"
long scaled_sum(const int *, long, int), ref_scaled_sum(const int *, long, int);

int main(void)
{
    static int a[100];
    for (int round = 0; round < 20000; round++) {
        long n = random_below(101);
        int scale = random_below(2000) - 1000;
        for (int i = 0; i < 100; i++)
            a[i] = (int)random_u32();
        CHECK_SAME(scaled_sum(a, n, scale), ref_scaled_sum(a, n, scale), n);
    }
    puts("ok");
}
