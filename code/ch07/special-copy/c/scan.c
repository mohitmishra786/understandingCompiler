// ANCHOR: scan
__attribute__((noinline))
static long sum_steps(const int *x, long n, long step)
{
    long total = 0;
    for (long i = 0; i < n; i += step)
        total += x[i];
    return total;
}

long sum_all(const int *x, long n)
{
    return sum_steps(x, n, 1);
}
// ANCHOR_END: scan

// ANCHOR: second
long sum_every_third(const int *x, long n)
{
    return sum_steps(x, n, 3);
}
// ANCHOR_END: second
