// ANCHOR: product
float product(const float *x, long n)
{
    float total = 1;
    for (long i = 0; i < n; i++)
        total *= x[i];
    return total;
}
// ANCHOR_END: product
