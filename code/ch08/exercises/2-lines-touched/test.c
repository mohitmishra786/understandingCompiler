#include "check.h"
uint64_t lines_touched(uint64_t address, uint64_t size);

int main(void)
{
    for (uint64_t address = 0; address < 200; address++)
        for (uint64_t size = 0; size < 300; size++) {
            uint64_t want = 0;
            for (uint64_t b = address; b < address + size; b++)
                want += b == address || b % 64 == 0;
            CHECK_SAME(lines_touched(address, size), want, address * 1000 + size);
        }
    return 0;
}
