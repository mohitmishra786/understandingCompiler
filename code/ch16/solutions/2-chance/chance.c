/* Shuffling destroys any connection between the name and the time. So the shuffled
 * differences show what chance can do. If the real one is rarely reached, it is probably
 * not chance. A common mistake is to look in one direction only: then a version that is
 * much faster seems to be no surprise. */
#include <stdlib.h>
#include <string.h>

static double difference(const double *x, int n) /* first half against second half */
{
    double d = 0;
    for (int i = 0; i < n; i++)
        d += x[i] - x[n + i];
    return d < 0 ? -d : d;
}

double chance(const double *a, const double *b, int n)
{
    enum { TRIES = 1000 };
    double *all = malloc(2 * (size_t)n * sizeof *all);
    memcpy(all, a, (size_t)n * sizeof *all);
    memcpy(all + n, b, (size_t)n * sizeof *all);
    double real = difference(all, n);
    int reached = 0;
    for (int t = 0; t < TRIES; t++) {
        for (int i = 2 * n - 1; i > 0; i--) {
            int other = (int)(rand() % (i + 1));
            double x = all[i];
            all[i] = all[other];
            all[other] = x;
        }
        reached += difference(all, n) >= real;
    }
    free(all);
    return (double)reached / TRIES;
}
