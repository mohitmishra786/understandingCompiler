#include "check.h"
typedef void line_fn(float *restrict, const float *restrict, float, long);
line_fn line, ref_line, line_overlapped, ref_line_overlapped;

int main(void)
{
    float b[40], got[40] = {0}, want[40] = {0};
    line_fn *others[] = {line, line_overlapped, ref_line_overlapped};
    for (int round = 0; round < 20000; round++) {
        long n = 2 + random_below(39);
        float k = (float)random_below(100) / 4;
        for (int i = 0; i < 40; i++)
            b[i] = (float)(random_below(2001) - 1000) / 8;
        ref_line(want, b, k, n);
        for (int j = 0; j < 3; j++) {
            others[j](got, b, k, n);
            CHECK_BYTES(got, want, (size_t)n * sizeof *got, n);
        }
    }
    puts("ok");
}
