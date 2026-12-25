#include "check.h"
uint32_t quotients(const uint32_t *, long, uint32_t);

int main(void)
{
    uint32_t x[50];
    for (int i = 0; i < 50000; i++) {
        long n = random_below(51);
        uint32_t d = i % 2 ? 10 : 1 + (uint32_t)random_below(1000), want = 0;
        for (long k = 0; k < n; k++) {
            x[k] = check_input(random_below(3 * CHECK_EDGES));
            want += x[k] / d;
        }
        CHECK_SAME(quotients(x, n, d), want, d);
    }
    return 0;
}
