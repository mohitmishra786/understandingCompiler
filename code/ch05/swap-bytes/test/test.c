#include "check.h"
uint32_t load_big(const uint8_t *), load_little(const uint8_t *), load_big_loop(const uint8_t *);

int main(void)
{
    static uint8_t bytes[64];
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        uint8_t *p = bytes + random_below(60);
        for (int n = 0; n < 4; n++)
            p[n] = (uint8_t)(x >> (24 - 8 * n));
        CHECK_SAME(load_big(p), x, x);
        CHECK_SAME(load_big_loop(p), x, x);
        for (int n = 0; n < 4; n++)
            p[n] = (uint8_t)(x >> 8 * n);
        CHECK_SAME(load_little(p), x, x);
    }
    puts("ok");
}
