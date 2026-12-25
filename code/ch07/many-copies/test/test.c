#include "check.h"
#include "../c/row.h"

static void plain(uint32_t *v, uint32_t k)
{
    v[0] += k;
    for (int i = 0; i < 32; i++)
        v[i % 16] += v[i % 16] >> 3 ^ v[(i + 1) % 16];
}

int main(void)
{
    uint32_t got[16], want[16];
    for (int i = 0; i < 20000; i++) {
        for (int k = 0; k < 16; k++)
            got[k] = want[k] = random_u32();
        sites[i % SITES](got);
        plain(want, (uint32_t)i % SITES);
        CHECK_BYTES(got, want, sizeof got, i);
    }
    puts("ok");
}
