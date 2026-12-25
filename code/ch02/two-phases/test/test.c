#include "check.h"
void make_samples(int *, long, uint32_t), ref_make_samples(int *, long, uint32_t);
long count_above(const int *, long, int), ref_count_above(const int *, long, int);

int main(void)
{
    static int a[1000], b[1000];
    for (int round = 0; round < 2000; round++) {
        long n = random_below(1001);
        uint32_t seed = random_u32();
        make_samples(a, n, seed);
        ref_make_samples(b, n, seed);
        CHECK_BYTES(a, b, sizeof a, n);
        int limit = random_below(4096);
        CHECK_SAME(count_above(a, n, limit), ref_count_above(a, n, limit), n);
    }
    puts("ok");
}
