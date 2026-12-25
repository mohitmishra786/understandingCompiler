// ANCHOR: freight
long freight(const int *grams, long n, int limit)
{
    long total = 0;
    for (long i = 0; i < n; i++) {
        if (grams[i] > limit)
            total += 3L * grams[i]; /* heavy: three times the price */
        else
            total += grams[i];
    }
    return total;
}
// ANCHOR_END: freight
