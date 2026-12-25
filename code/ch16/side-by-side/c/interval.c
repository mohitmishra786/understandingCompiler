#include <stdlib.h>
#include <string.h>
#include "interval.h"
enum { MOST = 1000, TRIES = 2000 };

static int by_size(const void *a, const void *b)
{
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

double middle(double *x, int n)
{
    qsort(x, (size_t)n, sizeof *x, by_size);
    return x[n / 2];
}

// ANCHOR: interval
/* 95% of the medians when we draw n of the n numbers again. */
struct range interval(const double *x, int n)
{
    double drawn[MOST], medians[TRIES];
    for (int t = 0; t < TRIES; t++) {
        for (int i = 0; i < n; i++)
            drawn[i] = x[rand() % n];
        medians[t] = middle(drawn, n);
    }
    middle(medians, TRIES); /* sorts them */
    int cut = TRIES / 40;
    return (struct range){medians[cut], medians[TRIES - cut]};
}
// ANCHOR_END: interval
