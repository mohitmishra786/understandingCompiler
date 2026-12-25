#include "check.h"
uint32_t next_with_same_count(uint32_t);

int main(void)
{
    for (uint32_t x = 1; x < 20000; x++) {
        uint32_t want = x + 1;
        while (__builtin_popcount(want) != __builtin_popcount(x))
            want++;
        CHECK_SAME(next_with_same_count(x), want, x);
    }
    CHECK_SAME(next_with_same_count(0x40000000u), 0x80000000u, 0);
    CHECK_SAME(next_with_same_count(0x7FFFFFFFu), 0xBFFFFFFFu, 0);
    return 0;
}
