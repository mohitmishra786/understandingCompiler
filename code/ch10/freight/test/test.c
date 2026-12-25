#include "check.h"
long freight(const int *, long, int), ref_freight(const int *, long, int), freight_rs(const int *, int);

int main(void)
{
    static int grams[1000];
    for (int round = 0; round < 200; round++) {
        long want = 0;
        int limit = random_below(5000);
        for (int i = 0; i < 1000; i++) {
            grams[i] = random_below(5000);
            want += (grams[i] > limit ? 3L : 1L) * grams[i];
        }
        CHECK_SAME(freight(grams, 1000, limit), want, round);
        CHECK_SAME(ref_freight(grams, 1000, limit), want, round);
        CHECK_SAME(freight_rs(grams, limit), want, round);
    }
    puts("ok");
}
