#include <stdbool.h>
#include "check.h"
struct port { bool full; unsigned value; };
struct sum { int state; unsigned left, total; };
bool sum_step(struct sum *t, struct port *p);

int main(void)
{
    for (int i = 0; i < 20000; i++) {
        unsigned n = (unsigned)random_below(20), want = 0, sent = 0, round = 0;
        struct sum t = {0};
        struct port p = {0};
        for (;;) {
            if (!p.full && random_below(3) == 0 && sent <= n) {
                p.value = sent ? random_u32() : n;
                p.full = true;
                want += sent++ ? p.value : 0;
            }
            if (sum_step(&t, &p))
                break;
            CHECK_SAME(++round < 100000, 1, n); /* it never ends */
        }
        CHECK_SAME(sent, n + 1, n);
        CHECK_SAME(t.total, want, n);
    }
    return 0;
}
