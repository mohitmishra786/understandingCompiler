#include "sums.h"

// ANCHOR: list
long sum_list(const struct node *p)
{
    long total = 0;
    for (; p; p = p->next)
        total += p->value;
    return total;
}
// ANCHOR_END: list

// ANCHOR: array
long sum_array(const long *x, long n)
{
    long total = 0;
    for (long i = 0; i < n; i++)
        total += x[i];
    return total;
}
// ANCHOR_END: array
