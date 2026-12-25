#include "check.h"
void twice(int *out, const int *in, long n);

int main(void)
{
    for (int round = 0; round < 10000; round++) {
        int in[40], out[40] = {0}, want[40] = {0};
        long n = 4 + round % 34;
        for (int i = 0; i < 40; i++) {
            in[i] = random_below(1 << 30);
            want[i] = i < n ? 2 * in[i] : 0;
        }
        twice(out, in, n);
        CHECK_BYTES(out, want, sizeof out, n);
        twice(in, in, n);
        CHECK_BYTES(in, want, (size_t)n * sizeof *in, n);
    }
    return 0;
}
