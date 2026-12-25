#include "check.h"
uint8_t parity_table[65536];
int parity_by_table(uint32_t), parity_by_folding(uint32_t);

static int plain(uint32_t x)
{
    int odd = 0;
    for (; x; x >>= 1)
        odd ^= (int)(x & 1);
    return odd;
}

int main(void)
{
    for (uint32_t i = 0; i < 65536; i++)
        parity_table[i] = (uint8_t)plain(i);
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        CHECK_SAME(parity_by_table(x), plain(x), x);
        CHECK_SAME(parity_by_folding(x), plain(x), x);
    }
    puts("ok");
}
