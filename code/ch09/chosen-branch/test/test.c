#include "check.h"
uint32_t word_cpp(uint32_t), word_zig(uint32_t), word_rs(uint32_t);
uint8_t byte_cpp(uint8_t), byte_zig(uint8_t);

int main(void)
{
    for (int i = 0; i < 200000; i++) {
        uint32_t x = check_input(i), want;
        uint8_t b[4];
        memcpy(b, &x, 4);
        want = (uint32_t)b[0] << 24 | (uint32_t)b[1] << 16 | (uint32_t)b[2] << 8 | b[3];
        CHECK_SAME(word_cpp(x), want, x);
        CHECK_SAME(word_zig(x), want, x);
        CHECK_SAME(word_rs(x), want, x);
        CHECK_SAME(byte_cpp(b[0]), b[0], x);
        CHECK_SAME(byte_zig(b[0]), b[0], x);
    }
    puts("ok");
}
