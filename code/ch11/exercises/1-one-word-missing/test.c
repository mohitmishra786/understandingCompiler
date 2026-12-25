#include "check.h"
void fade(float *sound, const float *strength, int n);

int main(void)
{
    for (int n = 0; n < 60; n++) {
        float x[60], want[60], half = 0.5f;
        for (int i = 0; i < 60; i++) {
            x[i] = (float)random_below(10000);
            want[i] = i < n ? x[i] / 2 : x[i];
        }
        fade(x, &half, n);
        CHECK_BYTES(x, want, sizeof x, n);
    }
    return 0;
}
