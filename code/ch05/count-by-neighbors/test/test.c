#include "check.h"
unsigned count_ones_8(uint8_t), count_ones(uint32_t), ref_count_ones(uint32_t);

static unsigned one_by_one(uint32_t x)
{
    unsigned n = 0;
    for (int i = 0; i < 32; i++)
        n += x >> i & 1;
    return n;
}

int main(void)
{
    for (unsigned x = 0; x < 256; x++)
        CHECK_SAME(count_ones_8((uint8_t)x), one_by_one(x), x);
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        CHECK_SAME(count_ones(x), one_by_one(x), x);
        CHECK_SAME(ref_count_ones(x), one_by_one(x), x);
    }
    puts("ok");
}
