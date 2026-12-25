#include "check.h"
struct divider { uint32_t multiplier; int shift; };
struct divider make_divider(uint32_t);
uint32_t divide(uint32_t, struct divider), divide_fixed(uint32_t, struct divider);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t divisor = random_u32() >> (1 + random_below(31)), x = check_input(i);
        if (divisor < 2)
            divisor = 2;
        struct divider d = make_divider(divisor);
        CHECK_SAME(divide_fixed(x, d), x / divisor, x);
        CHECK_SAME(divide_fixed(x - x % divisor, d), x / divisor, x);
    }
    CHECK_SAME(divide(100, make_divider(7)), 1, 100); /* the fault */
    puts("ok");
}
