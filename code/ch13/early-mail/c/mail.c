#include "mail.h"

// ANCHOR: relaxed
void put(struct mail *m, int price)
{
    atomic_store_explicit(&m->price, price, memory_order_relaxed);
    atomic_store_explicit(&m->ready, 1, memory_order_relaxed);
}

/* The price, or -1 if none has come yet. */
int look(struct mail *m)
{
    if (!atomic_load_explicit(&m->ready, memory_order_relaxed))
        return -1;
    return atomic_load_explicit(&m->price, memory_order_relaxed);
}
// ANCHOR_END: relaxed

// ANCHOR: ordered
void put_release(struct mail *m, int price)
{
    atomic_store_explicit(&m->price, price, memory_order_relaxed);
    atomic_store_explicit(&m->ready, 1, memory_order_release);
}

int look_acquire(struct mail *m)
{
    if (!atomic_load_explicit(&m->ready, memory_order_acquire))
        return -1;
    return atomic_load_explicit(&m->price, memory_order_relaxed);
}
// ANCHOR_END: ordered
