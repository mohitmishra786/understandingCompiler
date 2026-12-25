#include "check.h"
uint32_t mask(int);

int main(void)
{
    uint32_t want = 0;
    for (volatile int n = 0; n <= 32; n++) {
        CHECK_SAME(mask(n), want, n);
        want = 2 * want + 1;
    }
    return 0;
}
