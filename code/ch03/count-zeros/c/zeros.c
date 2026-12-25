// ANCHOR: zeros
long count_zeros(const int *p, long n)
{
    long zeros = 0;
    for (long i = 0; i < n; i++)
        if (p[i] == 0)
            zeros++;
    return zeros;
}
// ANCHOR_END: zeros
