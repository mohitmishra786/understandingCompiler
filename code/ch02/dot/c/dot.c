// ANCHOR: dot
float dot(const float *a, const float *b, long count)
{
    float sum = 0;
    for (long i = 0; i < count; i++)
        sum += a[i] * b[i];
    return sum;
}
// ANCHOR_END: dot
