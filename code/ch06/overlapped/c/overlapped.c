// ANCHOR: plain
void line(float *restrict a, const float *restrict b, float k, long n)
{
    for (long i = 0; i < n; i++)
        a[i] = b[i] * k + 1;
}
// ANCHOR_END: plain

// ANCHOR: overlapped
/* One round: finish a number, multiply the next, load a third. */
void line_overlapped(float *restrict a, const float *restrict b,
                     float k, long n)
{
    /* n is at least 2 */
    float product = b[0] * k, loaded = b[1];
    for (long i = 0; i < n - 2; i++) {
        a[i] = product + 1;
        product = loaded * k;
        loaded = b[i + 2];
    }
    a[n - 2] = product + 1;
    a[n - 1] = loaded * k + 1;
}
// ANCHOR_END: overlapped
