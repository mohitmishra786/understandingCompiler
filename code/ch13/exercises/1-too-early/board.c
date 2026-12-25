/* Exercise 1: one thread writes the departure of a train on a board, and another
 * one reads it. `written` says that both numbers are there. ThreadSanitizer
 * finds a data race. Repair the memory orders, and use no more than you need. */
#include <stdatomic.h>

static int hour, minute;
static atomic_int written;

void write_departure(int h, int m)
{
    hour = h;
    minute = m;
    atomic_store_explicit(&written, 1, memory_order_relaxed);
}

/* Minutes after midnight, or -1 if nothing is written yet. */
int read_departure(void)
{
    if (!atomic_load_explicit(&written, memory_order_relaxed))
        return -1;
    return hour * 60 + minute;
}
