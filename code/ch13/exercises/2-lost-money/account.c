/* Exercise 2: many threads pay into one account. Each load and each store is
 * atomic, and money still disappears. Repair it. */
#include <stdatomic.h>

void pay_in(atomic_long *account, long amount)
{
    long before = atomic_load(account);
    atomic_store(account, before + amount);
}
