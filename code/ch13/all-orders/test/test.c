#include "check.h"
#include "../c/orders.h"

int main(void)
{
    struct result r = as_written(), q = looked_first();
    CHECK_SAME(r.count[0][0] + r.count[0][1] + r.count[1][0], 6, 0);
    CHECK_SAME(r.count[1][1], 0, 0);
    CHECK_SAME(q.count[0][0] + q.count[0][1] + q.count[1][0] + q.count[1][1], 6, 1);
    CHECK_SAME(q.count[1][1], 4, 1);
    puts("ok");
}
