// ANCHOR: saxpy
void scale_and_add(float *restrict y, const float *restrict x,
                   float a, int n)
{
    for (int i = 0; i < n; i++)
        y[i] += a * x[i];
}
// ANCHOR_END: saxpy
