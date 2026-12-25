#include "guard.h"

// ANCHOR: total
long total(const int *cents, int n, int (*price)(int))
{
    long sum = 0;
    for (int i = 0; i < n; i++)
        sum += price(cents[i]);
    return sum;
}
// ANCHOR_END: total

// ANCHOR: guarded
/* price is nearly always plain. So ask, and use its body here. */
long total_guarded(const int *cents, int n, int (*price)(int))
{
    long sum = 0;
    for (int i = 0; i < n; i++)
        sum += price == plain ? cents[i] + cents[i] / 4
                              : price(cents[i]);
    return sum;
}
// ANCHOR_END: guarded
