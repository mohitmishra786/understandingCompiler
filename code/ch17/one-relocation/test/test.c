#include "check.h"
void patch_x86(unsigned char *, uint64_t, uint64_t);
uint32_t patch_arm(uint32_t, uint64_t, uint64_t);

/* What a processor does with the finished call. */
static uint64_t goes_to_x86(const unsigned char *gap, uint64_t place)
{
    int64_t d = gap[0] | gap[1] << 8 | gap[2] << 16 | (int64_t)(int8_t)gap[3] * (1 << 24);
    return place + 4 + (uint64_t)d;
}

static uint64_t goes_to_arm(uint32_t call, uint64_t place)
{
    int64_t words = call & 0x03ffffff;
    return place + (uint64_t)(words >= 1 << 25 ? words - (1 << 26) : words) * 4;
}

int main(void)
{
    for (int i = 0; i < 1000000; i++) {
        uint64_t place = 0x400000 + random_u32() % 0x4000000, target = 0x400000 + random_u32() % 0x4000000;
        unsigned char gap[4] = {0};
        patch_x86(gap, place, target);
        CHECK_SAME(goes_to_x86(gap, place), target, i);
        place &= ~3ull, target &= ~3ull;
        uint32_t call = patch_arm(0x94000000, place, target);
        CHECK_SAME(goes_to_arm(call, place), target, i);
        CHECK_SAME(call >> 26, 0x25, i);
    }
    puts("ok");
}
