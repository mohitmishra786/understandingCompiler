#include <pthread.h>
#include "check.h"
#include "../c/tally.h"
void ref_count_kinds(struct tally *, const unsigned char *, long);
void count_rs(const unsigned char *, size_t, uint64_t out[4]);
static unsigned char x[5000];
static struct own_line own[2];

static void *half(void *which)
{
    long k = (long)which;
    count_kinds(&own[k].tally, x + 2500 * k, 2500);
    return 0;
}

int main(void)
{
    CHECK_SAME(sizeof(struct tally), 32, 0);
    CHECK_SAME(sizeof(struct own_line), 64, 0);
    for (int round = 0; round < 200; round++) {
        struct tally one = {0}, plain = {0};
        uint64_t rust[4];
        pthread_t a;
        for (int i = 0; i < 5000; i++)
            x[i] = (unsigned char)random_u32();
        memset(own, 0, sizeof own);
        count_kinds(&one, x, 5000);
        ref_count_kinds(&plain, x, 5000);
        count_rs(x, 5000, rust);
        CHECK_SAME(pthread_create(&a, 0, half, (void *)1), 0, round);
        half((void *)0);
        pthread_join(a, 0);
        for (int k = 0; k < 4; k++) {
            CHECK_SAME(one.kinds[k], plain.kinds[k], k);
            CHECK_SAME(own[0].tally.kinds[k] + own[1].tally.kinds[k], plain.kinds[k], k);
            CHECK_SAME(rust[k], plain.kinds[k], k);
        }
    }
    puts("ok");
}
