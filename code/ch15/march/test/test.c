#include "check.h"
float swim(const float *, const float *, int);
int left_on(unsigned long, unsigned long), ref_left_on(unsigned long, unsigned long);
int left_on_cpp(unsigned long, unsigned long), left_on_zig(unsigned long, unsigned long);
unsigned left_on_rs(unsigned long, unsigned long);

int main(void)
{
    static float laps[1000], rest[1000];
    float far = 0;
    for (int i = 0; i < 1000; i++) {
        laps[i] = (float)random_below(100);
        rest[i] = (float)random_below(50);
        float d = laps[i] * 50 + rest[i];
        far = d > far ? d : far;
    }
    CHECK_SAME(swim(laps, rest, 1000), far, 0);
    for (int i = 0; i < 100000; i++) {
        unsigned long flags = random_u64(), off = random_u64();
        int want = ref_left_on(flags, off);
        CHECK_SAME(left_on(flags, off), want, i);
        CHECK_SAME(left_on_cpp(flags, off), want, i);
        CHECK_SAME(left_on_rs(flags, off), want, i);
        CHECK_SAME(left_on_zig(flags, off), want, i);
    }
    puts("ok");
}
