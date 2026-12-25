/* There are two places at which the function can stop, so there are two
 * states: waiting for n, and waiting for a number. What is still needed
 * after a stop is in the struct: how many numbers are left, and the sum so
 * far. `value` is used up at once, so it can stay a local variable.
 *
 * A common wrong answer keeps the loop and only stores the sum. Then `left`
 * is read from the port again, and a number is taken for n. */
#include <stdbool.h>

struct port { bool full; unsigned value; };
struct sum { int state; unsigned left, total; };

static bool port_read(struct port *p, unsigned *to)
{
    if (!p->full)
        return false;
    p->full = false;
    *to = p->value;
    return true;
}

bool sum_step(struct sum *t, struct port *p)
{
    unsigned value;
    if (t->state == 0) {
        if (!port_read(p, &t->left))
            return false;
        t->total = 0;
        t->state = 1;
    }
    for (; t->left > 0; t->left--) {
        if (!port_read(p, &value))
            return false;
        t->total += value;
    }
    return true;
}
