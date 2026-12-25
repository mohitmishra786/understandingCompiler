#include "tally.h"

// ANCHOR: count
void count_kinds(struct tally *t, const unsigned char *x, long n)
{
    for (long i = 0; i < n; i++)
        t->kinds[x[i] & 3]++;
}
// ANCHOR_END: count
