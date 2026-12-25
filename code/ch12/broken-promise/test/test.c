#include "check.h"
void divide(float *, const float *, int), divide_plain(float *, const float *, int);
void divide_value(float *, float, int), normalize_rs(float *, size_t);

int main(void)
{
    for (int n = 1; n < 40; n++) {
        float x[4][40], want[40], by = (float)(1 << random_below(8));
        for (int i = 0; i < 40; i++) {
            float v = i ? (float)random_below(1000) : by;
            want[i] = i < n ? v / by : v;
            for (int k = 0; k < 4; k++)
                x[k][i] = v;
        }
        divide(x[0], &by, n), divide_plain(x[1], &by, n);
        divide_value(x[2], by, n), normalize_rs(x[3], (size_t)n);
        for (int k = 0; k < 4; k++)
            CHECK_BYTES(x[k], want, sizeof want, k);
    }
    puts("ok");
}
