/* Exercise 3: a number n arrives at the port, then n more numbers. sum_step
 * is called again and again. It returns true when the sum is complete, and
 * false when it has to wait for the next number.
 *
 * This attempt is right only when it never has to wait: everything in its
 * local variables is lost when it returns. Repair it. The struct has room for
 * what must survive. */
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
    unsigned left, value, total = 0;
    if (!port_read(p, &left))
        return false;
    for (; left > 0; left--) {
        if (!port_read(p, &value))
            return false;
        total += value;
    }
    t->total = total;
    return true;
}
