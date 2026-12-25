/* A fence orders what stands in front of it and what stands behind it. The
 * store has to be in front and the load behind. */
#include <stdatomic.h>
#include <stdbool.h>

bool enter(atomic_int *mine, atomic_int *other)
{
    atomic_store_explicit(mine, 1, memory_order_relaxed);
    atomic_thread_fence(memory_order_seq_cst);
    return atomic_load_explicit(other, memory_order_relaxed) == 0;
}
