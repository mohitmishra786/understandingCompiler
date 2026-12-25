#include "check.h"
uint32_t polynomial(const uint32_t[8], uint32_t);

int main(void)
{
    uint32_t c[8];
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i), want = 0;
        for (int k = 7; k >= 0; k--) {
            c[k] = random_u32();
            want = want * x + c[k];
        }
        CHECK_SAME(polynomial(c, x), want, x);
    }
    return 0;
}
