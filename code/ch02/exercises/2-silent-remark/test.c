#include "check.h"
struct filter { long count, offset, last; };
void apply_offset(struct filter *, long *);

int main(void)
{
    static long x[300], y[300];
    for (int round = 0; round < 5000; round++) {
        struct filter f = {random_below(301), random_below(100) - 50, -1};
        long last = -1;
        for (int i = 0; i < 300; i++) {
            x[i] = y[i] = random_below(10000) - 5000;
            if (i < f.count)
                last = y[i] += f.offset;
        }
        long n = f.count;
        apply_offset(&f, x);
        CHECK_BYTES(x, y, sizeof x, n);
        CHECK_SAME(f.last, last, n);
    }
    return 0;
}
