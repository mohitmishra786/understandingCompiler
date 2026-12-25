/* After a failure `seen` is the new top card. The next attempt can succeed with
 * it, but `below` still leads to the old one. So set it in every round. */
#include <stdatomic.h>
#include "deck.h"

void lay(struct card *_Atomic *top, struct card *new)
{
    struct card *seen = atomic_load_explicit(top, memory_order_relaxed);
    do
        new->below = seen;
    while (!atomic_compare_exchange_weak_explicit(top, &seen, new, memory_order_release,
                                                  memory_order_relaxed));
}
