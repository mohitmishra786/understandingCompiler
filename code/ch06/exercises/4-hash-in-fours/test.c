#include "check.h"
uint32_t hash(const uint8_t *, long);

int main(void)
{
    uint8_t s[64];
    for (int i = 0; i < 200000; i++) {
        long n = random_below(64);
        uint32_t want = 0;
        for (long k = 0; k < n; k++) {
            s[k] = (uint8_t)random_u32();
            want = want * 31 + s[k];
        }
        CHECK_SAME(hash(s, n), want, n);
    }
    return 0;
}
