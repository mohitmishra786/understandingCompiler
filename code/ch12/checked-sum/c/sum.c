#include <limits.h>

// ANCHOR: plain
int sum(const int *x, long n)
{
    int s = 0;
    for (long i = 0; i < n; i++)
        s += x[i];
    return s;
}
// ANCHOR_END: plain

// ANCHOR: checked
/* Returns 0 if the sum does not fit into an int. */
_Bool sum_checked(const int *x, long n, int *result)
{
    int s = 0;
    for (long i = 0; i < n; i++)
        if (__builtin_add_overflow(s, x[i], &s))
            return 0;
    *result = s;
    return 1;
}
// ANCHOR_END: checked

// ANCHOR: wide
/* The same, if n is less than two billion. */
_Bool sum_wide(const int *x, long n, int *result)
{
    long s = 0;
    for (long i = 0; i < n; i++)
        s += x[i];
    *result = (int)s;
    return INT_MIN <= s && s <= INT_MAX;
}
// ANCHOR_END: wide
