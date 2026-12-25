#include "check.h"
uint32_t rotate(uint32_t, unsigned), rotate_rs(uint32_t, uint32_t), rotate_zig(uint32_t, uint32_t);
uint32_t rotate_7(uint32_t), rotate_7_xor(uint32_t), almost(uint32_t), ref_almost(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i), want = x;
        unsigned places = (unsigned)random_below(64);
        for (unsigned n = 0; n < places; n++)
            want = want * 2 + (want >> 31);
        CHECK_SAME(rotate(x, places), want, x);
        CHECK_SAME(rotate_rs(x, places), want, x);
        CHECK_SAME(rotate_zig(x, places), want, x);
        CHECK_SAME(rotate_7(x), rotate(x, 7), x);
        CHECK_SAME(rotate_7_xor(x), rotate(x, 7), x);
        CHECK_SAME(almost(x), ref_almost(x), x);
    }
    puts("ok");
}
