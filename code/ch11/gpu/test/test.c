#include "check.h"
void scale_and_add(float *y, const float *x, float a, int n);

int main(void)
{
    for (int n = 0; n < 100; n++) {
        float x[100], y[100], want[100];
        for (int i = 0; i < 100; i++) {
            x[i] = (float)random_below(1000), y[i] = (float)random_below(1000);
            want[i] = y[i] + (i < n ? 3 * x[i] : 0);
        }
        scale_and_add(y, x, 3, n);
        CHECK_BYTES(y, want, sizeof y, n);
    }
    puts("ok");
}
