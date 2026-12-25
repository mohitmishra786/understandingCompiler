#include <stdatomic.h>

// ANCHOR: lock
/* 0: the key hangs on the wall. 1: somebody has it. */
void take_key(atomic_int *key)
{
    while (atomic_exchange_explicit(key, 1, memory_order_acquire))
        while (atomic_load_explicit(key, memory_order_relaxed))
            ;
}

void give_back(atomic_int *key)
{
    atomic_store_explicit(key, 0, memory_order_release);
}
// ANCHOR_END: lock
