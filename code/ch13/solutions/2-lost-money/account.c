/* Load, addition and store have to be one step. Between two atomic steps
 * another thread can pay in, and the store throws its money away. */
#include <stdatomic.h>

void pay_in(atomic_long *account, long amount)
{
    atomic_fetch_add_explicit(account, amount, memory_order_relaxed);
}
