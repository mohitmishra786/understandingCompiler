#include "room.h"

// ANCHOR: relaxed
/* Walk in, and stay if nobody else is there. */
bool left_enters(struct room *r)
{
    atomic_store_explicit(&r->left, 1, memory_order_relaxed);
    return atomic_load_explicit(&r->right, memory_order_relaxed) == 0;
}
// ANCHOR_END: relaxed

bool right_enters(struct room *r)
{
    atomic_store_explicit(&r->right, 1, memory_order_relaxed);
    return atomic_load_explicit(&r->left, memory_order_relaxed) == 0;
}

/* The same with release and acquire. */
bool left_enters_ra(struct room *r)
{
    atomic_store_explicit(&r->left, 1, memory_order_release);
    return atomic_load_explicit(&r->right, memory_order_acquire) == 0;
}

bool right_enters_ra(struct room *r)
{
    atomic_store_explicit(&r->right, 1, memory_order_release);
    return atomic_load_explicit(&r->left, memory_order_acquire) == 0;
}

// ANCHOR: ordered
bool left_enters_sc(struct room *r)
{
    atomic_store(&r->left, 1);
    return atomic_load(&r->right) == 0;
}
// ANCHOR_END: ordered

bool right_enters_sc(struct room *r)
{
    atomic_store(&r->right, 1);
    return atomic_load(&r->left) == 0;
}
