/* Exercise 3: a concert has `room` seats. `reserve` takes one, if there is one
 * left. Now and then one seat too many is sold. Sell exactly `room` seats. */
#include <stdatomic.h>
#include <stdbool.h>

bool reserve(atomic_int *sold, int room)
{
    if (atomic_load(sold) >= room)
        return false;
    atomic_fetch_add(sold, 1);
    return true;
}
