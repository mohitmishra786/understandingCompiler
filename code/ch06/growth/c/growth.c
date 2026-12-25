// ANCHOR: chain
/* A price changes by a factor each day. The change over n days: */
float growth(const float *factor, long n)
{
    float total = 1;
    for (long i = 0; i < n; i++)
        total *= factor[i];
    return total;
}
// ANCHOR_END: chain
