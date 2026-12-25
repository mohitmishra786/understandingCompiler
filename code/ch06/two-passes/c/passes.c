// ANCHOR: two
void two_passes(float *restrict a, float *restrict b,
                const float *x, long n)
{
    for (long i = 0; i < n; i++)
        a[i] = x[i] * 2;
    for (long i = 0; i < n; i++)
        b[i] = x[i] + a[i];
}
// ANCHOR_END: two

// ANCHOR: one
void one_pass(float *restrict a, float *restrict b,
              const float *x, long n)
{
    for (long i = 0; i < n; i++) {
        a[i] = x[i] * 2;
        b[i] = x[i] + a[i];
    }
}
// ANCHOR_END: one
