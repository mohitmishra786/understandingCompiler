#include "check.h"
int ones(uint32_t), ones_loop(uint32_t), ones_neighbors(uint32_t), ones_cpp(uint32_t);
uint32_t ones_rs(uint32_t), ones_zig(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        int want = 0;
        for (int n = 0; n < 32; n++)
            want += (int)(x >> n & 1);
        CHECK_SAME(ones(x), want, x);
        CHECK_SAME(ones_loop(x), want, x);
        CHECK_SAME(ones_neighbors(x), want, x);
        CHECK_SAME(ones_cpp(x), want, x);
        CHECK_SAME(ones_rs(x), want, x);
        CHECK_SAME(ones_zig(x), want, x);
    }
    puts("ok");
}
