/* The answer to the question has to be still true when the seat is taken. The
 * exchange succeeds only if `sold` has not changed since the question. */
#include <stdatomic.h>
#include <stdbool.h>

bool reserve(atomic_int *sold, int room)
{
    int seen = atomic_load_explicit(sold, memory_order_relaxed);
    while (seen < room)
        if (atomic_compare_exchange_weak_explicit(sold, &seen, seen + 1, memory_order_relaxed,
                                                  memory_order_relaxed))
            return true;
    return false;
}
