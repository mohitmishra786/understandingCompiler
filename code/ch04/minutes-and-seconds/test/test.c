#include "check.h"
struct clock { unsigned minutes, seconds; };
struct clock split(unsigned), split_by(unsigned, unsigned);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        unsigned x = check_input(i), unit = random_u32() >> random_below(32) | 1;
        struct clock c = split(x);
        CHECK_SAME(c.minutes * 60LL + c.seconds, x, x);
        CHECK_SAME(c.seconds < 60, 1, x);
        c = split_by(x, unit);
        CHECK_SAME((long long)c.minutes * unit + c.seconds, x, x);
        CHECK_SAME(c.seconds < unit, 1, x);
    }
    puts("ok");
}
