#include "check.h"
int broken(const float *, int);

int main(void)
{
    static uint32_t bits[1000];
    static float reading[1000];
    int want = 0;
    for (int i = 0; i < 1000; i++) {
        int kind = random_below(4);
        bits[i] = kind == 0 ? 0x7fc00000u : kind == 1 ? 0xffc00001u : kind == 2 ? 0x7f800000u : 0x41a40000u;
        want += kind < 2;
    }
    memcpy(reading, bits, sizeof reading);
    CHECK_SAME(broken(reading, 1000), want, 0);
}
