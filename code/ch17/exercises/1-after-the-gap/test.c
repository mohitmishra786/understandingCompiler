#include "check.h"
int32_t fill(uint64_t symbol, int64_t addend, uint64_t place);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        uint64_t place = 0x400000 + random_u32() % 0x1000000, symbol = 0x400000 + random_u32() % 0x1000000;
        int behind = random_below(5); /* bytes of the instruction behind the gap */
        int offset = random_below(100) * 4; /* a field of a struct */
        int32_t gap = fill(symbol, offset - 4 - behind, place);
        CHECK_SAME(place + 4 + (uint64_t)behind + (uint64_t)(int64_t)gap, symbol + (uint64_t)offset, i);
    }
    puts("ok");
}
