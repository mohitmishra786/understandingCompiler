#include "check.h"
uint32_t insert(uint32_t, uint32_t, int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i), value = random_u32(), want = x;
        int width = i % 100 == 0 ? 32 : 1 + random_below(32), place = random_below(33 - width);
        for (int n = 0; n < width; n++) {
            uint32_t one = (uint32_t)1 << (place + n);
            want = value >> n & 1 ? want | one : want & ~one;
        }
        CHECK_SAME(insert(x, value, place, width), want, x);
    }
    return 0;
}
