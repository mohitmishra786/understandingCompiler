#include "check.h"
#include "../c/order.h"

int main(void)
{
    const struct step s[] = {{0, 1, 5}, {0, 2, 95}, {1, 3, 5}, {2, 3, 95}};
    struct layout best = best_order(4, s, 4);
    CHECK_SAME(best.jumps, 10, 0);
    CHECK_SAME(best.order[1], 2, 0);
    CHECK_SAME(best.order[2], 3, 0);
    for (int i = 0; i < 1000; i++) {
        struct step r[6];
        for (int k = 0; k < 6; k++)
            r[k] = (struct step){random_below(5), random_below(5), random_below(100)};
        best = best_order(5, r, 6);
        CHECK_SAME(jumps(best.order, 5, r, 6), best.jumps, i);
        const int straight[] = {0, 1, 2, 3, 4};
        CHECK_SAME(best.jumps <= jumps(straight, 5, r, 6), 1, i);
    }
    puts("ok");
}
