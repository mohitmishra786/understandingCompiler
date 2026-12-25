#include "check.h"
uint32_t tenth(uint32_t), tenth_by_hand(uint32_t), ref_tenth(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        CHECK_SAME(tenth(x), ref_tenth(x), x);
        CHECK_SAME(tenth_by_hand(x), ref_tenth(x), x);
    }
    for (uint32_t q = 0; q < 429496729; q += 1021) { /* next to a multiple of 10 */
        CHECK_SAME(tenth_by_hand(10 * q + 9), q, 10 * q + 9);
        CHECK_SAME(tenth_by_hand(10 * q + 10), q + 1, 10 * q + 10);
    }
    puts("ok");
}
