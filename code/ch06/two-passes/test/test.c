#include "check.h"
typedef void pass_fn(float *restrict, float *restrict, const float *, long);
pass_fn two_passes, ref_two_passes, one_pass, ref_one_pass;
void doubled_plus_one_rs(float *, const float *, long);

int main(void)
{
    float x[40], a[40], b[40], want_a[40], want_b[40];
    pass_fn *others[] = {two_passes, one_pass, ref_one_pass};
    for (int round = 0; round < 20000; round++) {
        long n = random_below(41);
        for (int i = 0; i < 40; i++) {
            x[i] = (float)(random_below(4001) - 2000) / 16;
            a[i] = b[i] = want_a[i] = want_b[i] = 0;
        }
        ref_two_passes(want_a, want_b, x, n);
        for (int k = 0; k < 3; k++) {
            others[k](a, b, x, n);
            CHECK_BYTES(a, want_a, sizeof a, n);
            CHECK_BYTES(b, want_b, sizeof b, n);
        }
        doubled_plus_one_rs(a, x, n);
        for (int i = 0; i < n; i++)
            CHECK_SAME(a[i] == 2 * x[i] + 1, 1, i);
    }
    puts("ok");
}
