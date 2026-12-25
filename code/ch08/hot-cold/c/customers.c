#include "customers.h"

// ANCHOR: whole
long count_rich(const struct customer *c, long n, int limit)
{
    long found = 0;
    for (long i = 0; i < n; i++)
        found += c[i].points >= limit;
    return found;
}
// ANCHOR_END: whole

// ANCHOR: split
long count_rich_split(const struct customer_hot *c, long n, int limit)
{
    long found = 0;
    for (long i = 0; i < n; i++)
        found += c[i].points >= limit;
    return found;
}
// ANCHOR_END: split
