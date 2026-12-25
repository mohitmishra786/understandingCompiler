#include "check.h"
double chance(const double *a, const double *b, int n);
enum { N = 40 };

static void fill(double *x, double middle)
{
    for (int i = 0; i < N; i++)
        x[i] = middle + (double)random_below(1000) / 100;
}

int main(void)
{
    double a[N], b[N], sum = 0;
    int rare = 0;
    for (int t = 0; t < 200; t++) { /* no difference: every share is equally likely */
        fill(a, 100), fill(b, 100);
        double p = chance(a, b, N);
        CHECK_SAME(p >= 0 && p <= 1, 1, t);
        sum += p;
        rare += p < 0.05;
    }
    CHECK_SAME(sum / 200 > 0.4 && sum / 200 < 0.6, 1, (int)(sum / 2));
    CHECK_SAME(rare < 25, 1, rare);
    for (int t = 0; t < 20; t++) { /* 5% slower, and 5% faster */
        fill(a, 100), fill(b, t % 2 ? 105 : 95);
        CHECK_SAME(chance(a, b, N) < 0.01, 1, t);
    }
    puts("ok");
}
