// ANCHOR: warmer
void warmer(int *degrees, long n, int by)
{
    for (long i = 0; i < n; i++)
        degrees[i] += by;
}
// ANCHOR_END: warmer
