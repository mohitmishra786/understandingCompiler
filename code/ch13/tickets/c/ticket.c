#include <stdatomic.h>

// ANCHOR: ticket
atomic_int last_ticket;

int next_ticket(void)
{
    int old = atomic_fetch_add_explicit(&last_ticket, 1,
                                        memory_order_relaxed);
    return old + 1;
}

void one_more(void)
{
    atomic_fetch_add_explicit(&last_ticket, 1, memory_order_relaxed);
}
// ANCHOR_END: ticket
