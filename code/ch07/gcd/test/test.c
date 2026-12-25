#include "check.h"
unsigned gcd(unsigned, unsigned), ref_gcd(unsigned, unsigned), gcd_rs(unsigned, unsigned);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM / 2; i++) {
        unsigned a = check_input(i), b = check_input(random_below(80)), want = ref_gcd(a, b);
        CHECK_SAME(gcd(a, b), want, a);
        CHECK_SAME(gcd_rs(a, b), want, a);
        if (want)
            CHECK_SAME(a % want + b % want, 0, a);
    }
    CHECK_SAME(gcd(1836311903, 1134903170), 1, 46); /* two Fibonacci numbers */
    puts("ok");
}
