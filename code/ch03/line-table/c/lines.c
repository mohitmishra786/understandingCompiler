// ANCHOR: lines
long scaled_sum(const int *p, long n, int scale)
{
    long sum = 0;
    for (long i = 0; i < n; i++) {
        long offset = scale * 10L;
        sum += p[i] + offset;
    }
    return sum;
}
// ANCHOR_END: lines
