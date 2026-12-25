#include "check.h"
uint32_t next_power(uint32_t), next_power_counted(uint32_t), ref_next_power(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i) >> random_below(32);
        if (x == 0 || x > 0x80000000u)
            continue;
        uint32_t want = 1;
        while (want < x)
            want *= 2;
        CHECK_SAME(next_power(x), want, x);
        CHECK_SAME(ref_next_power(x), want, x);
        CHECK_SAME(next_power_counted(x), want, x);
    }
    puts("ok");
}
