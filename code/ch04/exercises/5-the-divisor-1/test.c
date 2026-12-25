#include "check.h"
uint32_t quotient(uint32_t, uint32_t);

int main(void)
{
    static const uint32_t divisors[] = {1, 2, 3, 7, 10, 16, 0x7FFFFFFF, 0x80000000, 0x80000001, 0xC0000000, 0xFFFFFFFF};
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i), divisor = random_u32() >> random_below(32);
        divisor += divisor == 0;
        CHECK_SAME(quotient(x, divisor), x / divisor, x);
        divisor = divisors[i % (int)(sizeof divisors / sizeof *divisors)];
        CHECK_SAME(quotient(x, divisor), x / divisor, x);
    }
    return 0;
}
