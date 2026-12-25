#include "check.h"
#include "fold.h"
static struct operand n(int number) { return (struct operand){true, number, 0}; }
static struct operand v(int value) { return (struct operand){false, 0, value}; }

/* 1000 + number if it is known, the value if it is an operand, -1 if it is nothing. */
static int seen(struct operand a, char op, struct operand b)
{
    struct operand r = fold(a, op, b);
    return r.known ? 1000 + r.number : r.value;
}

int main(void)
{
    CHECK_SAME(seen(n(6), '*', n(7)), 1042, 0);
    CHECK_SAME(seen(n(7), '/', n(2)), 1003, 1);
    CHECK_SAME(seen(v(5), '+', v(6)), NOTHING, 2);
    CHECK_SAME(seen(v(5), '+', n(0)), 5, 3);
    CHECK_SAME(seen(n(0), '+', v(5)), 5, 4);
    CHECK_SAME(seen(v(5), '-', n(0)), 5, 5);
    CHECK_SAME(seen(n(0), '-', v(5)), NOTHING, 6);
    CHECK_SAME(seen(v(5), '*', n(1)), 5, 7);
    CHECK_SAME(seen(n(1), '*', v(5)), 5, 8);
    CHECK_SAME(seen(v(5), '*', n(0)), 1000, 9);
    CHECK_SAME(seen(n(0), '*', v(5)), 1000, 10);
    CHECK_SAME(seen(v(5), '-', v(5)), 1000, 11);
    CHECK_SAME(seen(v(5), '/', n(1)), 5, 12);
    CHECK_SAME(seen(n(1), '/', v(5)), NOTHING, 13);
    CHECK_SAME(seen(v(5), '/', n(0)), NOTHING, 14);
    CHECK_SAME(seen(n(8), '/', n(0)), NOTHING, 15);
    CHECK_SAME(seen(v(5), '*', n(2)), NOTHING, 16);
    puts("ok");
}
