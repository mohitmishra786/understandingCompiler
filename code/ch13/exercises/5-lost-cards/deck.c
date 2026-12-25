/* Exercise 5: threads lay cards on one deck, without a lock. `lay` puts the new
 * card on top with one compare and exchange. Some cards are lost. Find out
 * what happens when the exchange fails, and repair it. */
#include <stdatomic.h>
#include "deck.h"

void lay(struct card *_Atomic *top, struct card *new)
{
    struct card *seen = atomic_load(top);
    new->below = seen;
    while (!atomic_compare_exchange_weak(top, &seen, new))
        ;
}
