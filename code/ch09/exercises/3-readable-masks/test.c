#include "check.h"
unsigned high_half(unsigned char x), every_fourth(unsigned x);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        uint32_t x = random_u32();
        CHECK_SAME(high_half((unsigned char)x), x & 0xF0, x);
        CHECK_SAME(every_fourth(x), x & 0x1111, x);
    }
    return 0;
}
