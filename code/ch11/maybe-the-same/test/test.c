#include "check.h"
void mix(uint8_t *, const uint8_t *, const uint8_t *, long), ref_mix(uint8_t *, const uint8_t *, const uint8_t *, long);
void mix_apart(uint8_t *, const uint8_t *, const uint8_t *, long), mix_rs(uint8_t *, const uint8_t *, const uint8_t *, size_t);

int main(void)
{
    for (int round = 0; round < 20000; round++) {
        uint8_t a[80], b[80], want[80], out[80] = {0};
        long n = round % 80;
        for (int i = 0; i < 80; i++) {
            a[i] = (uint8_t)random_u32(), b[i] = (uint8_t)random_u32();
            want[i] = i < n ? (uint8_t)((a[i] + b[i] + 1) / 2) : 0;
        }
        switch (round % 3) {
        case 0: mix(out, a, b, n); break;
        case 1: mix_apart(out, a, b, n); break;
        default: mix_rs(out, a, b, (size_t)n);
        }
        CHECK_BYTES(out, want, sizeof out, n);
        /* The result may lie over the input. Then the order of the rounds counts. */
        uint8_t x[80], y[80];
        int gap = random_below(20);
        memcpy(x, a, sizeof x), memcpy(y, a, sizeof y);
        mix(x + gap, x, b, 60), ref_mix(y + gap, y, b, 60);
        CHECK_BYTES(x, y, sizeof x, gap);
    }
    puts("ok");
}
