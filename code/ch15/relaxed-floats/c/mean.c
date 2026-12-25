#include <math.h>

// ANCHOR: mean
/* The mean of all readings. A broken sensor sends NAN: skip it. */
float mean(const float *reading, int n)
{
    float sum = 0;
    int good = 0;
    for (int i = 0; i < n; i++)
        if (!isnan(reading[i])) {
            sum += reading[i];
            good++;
        }
    return sum / (float)good;
}
// ANCHOR_END: mean
