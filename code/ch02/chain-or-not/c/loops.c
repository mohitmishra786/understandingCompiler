// ANCHOR: loops
float product_of(const float *a, long count)
{
    float product = 1;
    for (long i = 0; i < count; i++)
        product *= a[i];
    return product;
}

void scale_all(float *a, long count, float factor)
{
    for (long i = 0; i < count; i++)
        a[i] *= factor;
}
// ANCHOR_END: loops
