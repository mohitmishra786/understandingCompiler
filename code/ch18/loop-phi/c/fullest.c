// ANCHOR: fullest
/* The fullest of n buckets. */
int fullest(const int *bucket, int n)
{
    int most = 0;
    for (int i = 0; i < n; i++)
        if (bucket[i] > most)
            most = bucket[i];
    return most;
}
// ANCHOR_END: fullest
