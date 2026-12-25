// ANCHOR: dot
int dot_bytes(const unsigned char *x, const signed char *w, long n)
{
    int sum = 0;
    for (long i = 0; i < n; i++)
        sum += x[i] * w[i];
    return sum;
}
// ANCHOR_END: dot
