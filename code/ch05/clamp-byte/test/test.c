#include "check.h"
uint8_t clamp_byte(int), ref_clamp_byte(int), clamp_with_bits(int), clamp_byte_rs(int);

static void check(int x)
{
    int want = 0;
    if (x > 0)
        want = x < 255 ? x : 255;
    CHECK_SAME(clamp_byte(x), want, x);
    CHECK_SAME(ref_clamp_byte(x), want, x);
    CHECK_SAME(clamp_with_bits(x), want, x);
    CHECK_SAME(clamp_byte_rs(x), want, x);
}

int main(void)
{
    for (int x = -1000; x <= 1000; x++)
        check(x);
    for (int i = 0; i < CHECK_RANDOM; i++)
        check((int)check_input(i));
    puts("ok");
}
