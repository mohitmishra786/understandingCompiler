/* The store of `written` releases both numbers, and the load acquires them. One
 * of the two alone is not enough. Nothing here needs a stronger order. */
#include <stdatomic.h>

static int hour, minute;
static atomic_int written;

void write_departure(int h, int m)
{
    hour = h;
    minute = m;
    atomic_store_explicit(&written, 1, memory_order_release);
}

/* Minutes after midnight, or -1 if nothing is written yet. */
int read_departure(void)
{
    if (!atomic_load_explicit(&written, memory_order_acquire))
        return -1;
    return hour * 60 + minute;
}
