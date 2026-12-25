// ANCHOR: smooth
/* Each value is mixed with the smoothed value in front of it. */
void smooth(float *x, long count)
{
    for (long i = 1; i < count; i++)
        x[i] = 0.5f * x[i] + 0.5f * x[i - 1];
}
// ANCHOR_END: smooth

// ANCHOR: blur
/* Each value is mixed with the original value in front of it. */
void blur(float *restrict out, const float *restrict x, long count)
{
    for (long i = 1; i < count; i++)
        out[i] = 0.5f * x[i] + 0.5f * x[i - 1];
}
// ANCHOR_END: blur
