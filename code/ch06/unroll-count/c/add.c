// ANCHOR: plain
void add(float *a, const float *b, const float *c, long n)
{
    for (long i = 0; i < n; i++)
        a[i] = b[i] + c[i];
}
// ANCHOR_END: plain

// ANCHOR: four
void add_four(float *a, const float *b, const float *c, long n)
{
    long i = 0;
    for (; i + 4 <= n; i += 4) {
        a[i] = b[i] + c[i];
        a[i + 1] = b[i + 1] + c[i + 1];
        a[i + 2] = b[i + 2] + c[i + 2];
        a[i + 3] = b[i + 3] + c[i + 3];
    }
    for (; i < n; i++)
        a[i] = b[i] + c[i];
}
// ANCHOR_END: four
