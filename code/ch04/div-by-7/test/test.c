#include "check.h"
uint32_t weeks(uint32_t), weeks_by_hand(uint32_t), ref_weeks(uint32_t);
uint32_t weeks_cpp(uint32_t), weeks_rs(uint32_t), weeks_zig(uint32_t);

static void check(uint32_t x, uint32_t want)
{
    CHECK_SAME(weeks(x), want, x);
    CHECK_SAME(weeks_by_hand(x), want, x);
    CHECK_SAME(weeks_cpp(x), want, x);
    CHECK_SAME(weeks_rs(x), want, x);
    CHECK_SAME(weeks_zig(x), want, x);
}

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        check(x, ref_weeks(x));
    }
    for (uint32_t q = 0; q < 613566756; q += 1021) {
        check(7 * q, q);
        check(7 * q + 6, q);
    }
    puts("ok");
}
