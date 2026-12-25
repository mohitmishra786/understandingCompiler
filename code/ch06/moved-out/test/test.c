#include "check.h"
void fade(uint32_t *, long, uint32_t), ref_fade(uint32_t *, long, uint32_t);
void share(uint32_t *, long, uint32_t, uint32_t);
void ref_share(uint32_t *, long, uint32_t, uint32_t);

int main(void)
{
    uint32_t got[30], want[30];
    for (int round = 0; round < 50000; round++) {
        long n = random_below(31);
        uint32_t x = random_u32(), parts = 1 + random_u32() % 100;
        for (int i = 0; i < 30; i++)
            got[i] = want[i] = random_below(3) ? random_u32() : 0;
        fade(got, n, x);
        ref_fade(want, n, x);
        CHECK_BYTES(got, want, sizeof got, n);
        share(got, n, x, parts);
        ref_share(want, n, x, parts);
        CHECK_BYTES(got, want, sizeof got, n);
    }
    /* Nobody has anything, so there is no division, even with 0 parts. */
    memset(got, 0, sizeof got);
    share(got, 30, 100, 0);
    CHECK_SAME(got[0], 0, 0);
    puts("ok");
}
