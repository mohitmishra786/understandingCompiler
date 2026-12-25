#include "check.h"
uint32_t reverse_bits(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i), want = 0;
        for (int n = 0; n < 32; n++)
            want |= (x >> n & 1) << (31 - n);
        CHECK_SAME(reverse_bits(x), want, x);
    }
    return 0;
}
