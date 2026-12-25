/* The program of exercise 1. Do not change it: only flags.txt counts. */
#include <stdio.h>
static const int price[] = {350, 420, 1190, 280, 90, 640, 1250, 310};

static int sum(const int *p, int n)
{
    int s = 0;
    for (int i = 0; i < n; i++)
        s += p[i];
    return s;
}

int dearest(const int *p, int n)
{
    int best = 0;
    for (int i = 0; i < n; i++)
        best = p[i] > best ? p[i] : best;
    return best;
}

int cheapest(const int *p, int n) /* nobody calls it */
{
    int best = p[0];
    for (int i = 1; i < n; i++)
        best = p[i] < best ? p[i] : best;
    return best;
}

int main(int argc, char **argv)
{
    (void)argv;
    int n = argc < 8 ? 8 : argc % 8;
    printf("%d %d\n", sum(price, n), dearest(price, n));
}
