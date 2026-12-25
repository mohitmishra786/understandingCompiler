#include "check.h"
#include "../c/station.h"

int main(void)
{
    int raw[100];
    for (int round = 0; round < 20000; round++) {
        int n = random_below(101), best = -64;
        for (int i = 0; i < n; i++) {
            raw[i] = random_below(1024);
            CHECK_SAME(celsius(raw[i]), raw[i] / 8 - 64, raw[i]);
            best = raw[i] / 8 - 64 > best ? raw[i] / 8 - 64 : best;
        }
        CHECK_SAME(warmest(raw, n), best, n);
    }
    puts("ok");
}
