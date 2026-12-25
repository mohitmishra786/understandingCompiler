#include "check.h"
uint32_t sum(const uint32_t *, long), ref_sum(const uint32_t *, long);

int main(void)
{
    static uint32_t x[60];
    for (int round = 0; round < 50000; round++) {
        long n = random_below(61);
        for (int i = 0; i < n; i++)
            x[i] = random_u32();
        CHECK_SAME(sum(x, n), ref_sum(x, n), n);
    }
    puts("ok");
}
