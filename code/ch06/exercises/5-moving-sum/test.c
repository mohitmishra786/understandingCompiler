#include "check.h"
void moving_sums(uint32_t *, const uint32_t *, long, long);

int main(void)
{
    uint32_t x[50], got[50] = {0}, want[50] = {0};
    for (int i = 0; i < 20000; i++) {
        long n = 1 + random_below(50), width = 1 + random_below((int)n);
        for (long k = 0; k < n; k++)
            x[k] = random_u32();
        for (long k = 0; k + width <= n; k++) {
            want[k] = 0;
            for (long j = 0; j < width; j++)
                want[k] += x[k + j];
        }
        moving_sums(got, x, n, width);
        for (long k = 0; k + width <= n; k++)
            CHECK_SAME(got[k], want[k], k);
    }
    return 0;
}
