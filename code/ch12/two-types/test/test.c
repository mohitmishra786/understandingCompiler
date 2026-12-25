#include "check.h"
struct sound { float *sample; int count; };
void half_all(struct sound *);
_Bool below_zero(float), below_zero_cpp(float), below_zero_rs(float), below_zero_zig(float);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t bits = check_input(i);
        float x;
        memcpy(&x, &bits, sizeof x);
        CHECK_SAME(below_zero(x), bits >> 31, bits);
        CHECK_SAME(below_zero_cpp(x), bits >> 31, bits);
        CHECK_SAME(below_zero_rs(x), bits >> 31, bits);
        CHECK_SAME(below_zero_zig(x), bits >> 31, bits);
    }
    for (int n = 0; n < 40; n++) {
        float x[40], want[40];
        for (int i = 0; i < 40; i++)
            x[i] = (float)random_below(1000), want[i] = i < n ? x[i] / 2 : x[i];
        struct sound s = {x, n};
        half_all(&s);
        CHECK_BYTES(x, want, sizeof x, n);
    }
    puts("ok");
}
