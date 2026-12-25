#include "check.h"
unsigned green(uint16_t), ref_green(uint16_t), green_rs(uint16_t), green_zig(uint16_t);
uint16_t with_green(uint16_t, unsigned), ref_with_green(uint16_t, unsigned), with_green_zig(uint16_t, unsigned);

int main(void)
{
    for (unsigned p = 0; p < 65536; p++) {
        uint16_t pixel = (uint16_t)p;
        unsigned want = p / 32 % 64;
        CHECK_SAME(green(pixel), want, p);
        CHECK_SAME(ref_green(pixel), want, p);
        CHECK_SAME(green_rs(pixel), want, p);
        CHECK_SAME(green_zig(pixel), want, p);
        for (unsigned value = 0; value < 200; value += 7) {
            unsigned changed = p - want * 32 + value % 64 * 32;
            CHECK_SAME(with_green(pixel, value), changed, p);
            CHECK_SAME(ref_with_green(pixel, value), changed, p);
            CHECK_SAME(with_green_zig(pixel, value), changed, p);
        }
    }
    puts("ok");
}
