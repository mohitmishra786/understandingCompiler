#include "check.h"
void smooth(float *, long), ref_smooth(float *, long), smooth_rs(float *, long);
void blur(float *restrict, const float *restrict, long), ref_blur(float *restrict, const float *restrict, long);
void blur_rs(float *, const float *, long);

int main(void)
{
    static float x[200], y[200], z[200], out[200], out_rs[200], want[200];
    for (int round = 0; round < 5000; round++) {
        long n = random_below(201);
        /* Whole numbers without rounding in blur. In smooth each round halves
         * the sum, so the numbers of a long array would round, and Arm64
         * rounds differently. There the test uses short pieces. */
        for (int i = 0; i < 200; i++) {
            x[i] = y[i] = z[i] = (float)(random_below(2001) - 1000);
            out[i] = out_rs[i] = want[i] = 0;
        }
        blur(out, x, n);
        blur_rs(out_rs, x, n);
        ref_blur(want, x, n);
        CHECK_BYTES(out, want, sizeof out, n);
        CHECK_BYTES(out_rs, want, sizeof out, n);
        for (long at = 0; at + 10 <= n; at += 10) {
            smooth(x + at, 10);
            smooth_rs(y + at, 10);
            ref_smooth(z + at, 10);
        }
        CHECK_BYTES(x, z, sizeof x, n);
        CHECK_BYTES(y, z, sizeof x, n);
    }
    puts("ok");
}
