// ANCHOR: every
long sum_every(const int *x, long n, long step)
{
    long total = 0;
    for (long i = 0; i < n; i += step)
        total += x[i];
    return total;
}
// ANCHOR_END: every
