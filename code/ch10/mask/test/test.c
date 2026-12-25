#include "check.h"
uint32_t choose(uint32_t, uint32_t, uint32_t), ref_choose(uint32_t, uint32_t, uint32_t), choose_zig(uint32_t, uint32_t, uint32_t);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        uint32_t a = random_u32(), b = random_u32(), yes = random_u32() & 1, want = yes ? a : b;
        CHECK_SAME(choose(yes, a, b), want, a);
        CHECK_SAME(ref_choose(yes, a, b), want, a);
        CHECK_SAME(choose_zig(yes, a, b), want, a);
    }
    puts("ok");
}
