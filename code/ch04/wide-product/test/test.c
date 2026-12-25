#include "check.h"
int64_t wide(int32_t, int32_t), too_late(int32_t, int32_t);
uint64_t high_half(uint64_t, uint64_t);

/* The upper half by the method from school, with digits of 32 bits. */
static uint64_t by_hand(uint64_t a, uint64_t b)
{
    uint64_t a0 = (uint32_t)a, a1 = a >> 32, b0 = (uint32_t)b, b1 = b >> 32;
    uint64_t middle = a1 * b0 + (a0 * b0 >> 32);
    uint64_t other = a0 * b1 + (uint32_t)middle;
    return a1 * b1 + (middle >> 32) + (other >> 32);
}

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int32_t a = (int32_t)check_input(i), b = (int32_t)check_input(i / 7);
        int64_t want = 0;
        for (int k = 0; k < 32; k++) /* one shifted copy for each bit */
            if ((uint32_t)b >> k & 1)
                want += (k == 31 ? -1 : 1) * (int64_t)a * ((int64_t)1 << k);
        CHECK_SAME(wide(a, b), want, a);
        CHECK_SAME(too_late(a, b), (int64_t)(uint32_t)want, a);
        uint64_t c = random_u64(), d = random_u64();
        CHECK_SAME(high_half(c, d), by_hand(c, d), a);
    }
    puts("ok");
}
