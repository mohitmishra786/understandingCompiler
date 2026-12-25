/* Exercise 4: this is the room of section 13.10, and two people meet in it all
 * the same. There is a fence. What is wrong with it? */
#include <stdatomic.h>
#include <stdbool.h>

bool enter(atomic_int *mine, atomic_int *other)
{
    atomic_thread_fence(memory_order_seq_cst);
    atomic_store_explicit(mine, 1, memory_order_relaxed);
    return atomic_load_explicit(other, memory_order_relaxed) == 0;
}
