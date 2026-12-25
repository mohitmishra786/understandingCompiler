// ANCHOR: clones
__attribute__((target_clones("avx512f", "avx2", "default")))
long total(const int *x, long n)
{
    long sum = 0;
    for (long i = 0; i < n; i++)
        sum += x[i];
    return sum;
}
// ANCHOR_END: clones
