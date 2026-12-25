#include "check.h"
struct table { long value[64]; };
long both(const struct table *, const struct table *);

int main(void)
{
    static struct table a, b;
    for (int round = 0; round < 1000; round++) {
        long want = 0;
        for (int i = 0; i < 64; i++) {
            a.value[i] = (int)random_u32();
            b.value[i] = (int)random_u32();
            want += a.value[i] - b.value[i];
        }
        CHECK_SAME(both(&a, &b), want, round);
    }
    return 0;
}
