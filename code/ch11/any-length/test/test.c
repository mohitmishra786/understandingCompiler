#include "check.h"
void warmer(int *, long, int), ref_warmer(int *, long, int);

int main(void)
{
    for (int round = 0; round < 2000; round++) {
        long n = round % 50;
        int x[64], want[64], by = random_below(100);
        for (int k = 0; k < 64; k++) {
            x[k] = random_below(1 << 30);
            want[k] = x[k] + (k >= 3 && k < 3 + n ? by : 0);
        }
        (round % 2 ? warmer : ref_warmer)(x + 3, n, by);
        CHECK_BYTES(x, want, sizeof x, n);
    }
    puts("ok");
}
