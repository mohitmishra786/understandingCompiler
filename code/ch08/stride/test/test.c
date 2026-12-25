#include "check.h"
long sum_every(const int *, long, long), ref_sum_every(const int *, long, long);

int main(void)
{
    static int x[300];
    for (int i = 0; i < 300; i++)
        x[i] = (int)random_u32();
    for (long n = 0; n <= 300; n++)
        for (long step = 1; step < 40; step++) {
            long want = 0;
            for (long i = 0; i < n; i++)
                want += i % step ? 0 : x[i];
            CHECK_SAME(sum_every(x, n, step), want, n);
            CHECK_SAME(ref_sum_every(x, n, step), want, n);
        }
    puts("ok");
}
