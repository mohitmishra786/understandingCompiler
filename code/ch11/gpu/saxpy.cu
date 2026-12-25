#include "names.h"

// ANCHOR: saxpy
extern "C" __global__ void
scale_and_add(float *y, const float *x, float a, int n)
{
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n)
        y[i] += a * x[i];
}
// ANCHOR_END: saxpy
