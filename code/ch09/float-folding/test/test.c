#include <math.h>
#include "check.h"
double sum(void), ref_sum(void), diagonal(double), ref_diagonal(double), nothing_left(double), ref_nothing_left(double);

static uint64_t bits(double x)
{
    uint64_t b;
    memcpy(&b, &x, 8);
    return b;
}

int main(void)
{
    CHECK_SAME(bits(sum()), 0x3FD3333333333334, 0);
    CHECK_SAME(bits(ref_sum()), 0x3FD3333333333334, 0);
    CHECK_SAME(isnan(nothing_left(INFINITY)), 1, 0);
    CHECK_SAME(isnan(ref_nothing_left(INFINITY)), 1, 0);
    for (int i = 0; i < 100000; i++) {
        double x = (double)(int)check_input(i) / 1024;
        CHECK_SAME(bits(diagonal(x)), bits(ref_diagonal(x)), i);
        CHECK_SAME(bits(nothing_left(x)), bits(ref_nothing_left(x)), i);
    }
    puts("ok");
}
