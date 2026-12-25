#include "check.h"
unsigned flip_and_add(unsigned);
int minus(int), minus_wrapping(int), minus_checked(int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        unsigned x = check_input(i);
        CHECK_SAME(flip_and_add(x), 0u - x, x);
        CHECK_SAME(minus_wrapping((int)x), (int)(0u - x), x);
        if (x != 0x80000000u) { /* has no positive partner */
            CHECK_SAME(minus((int)x), (int)(0u - x), x);
            CHECK_SAME(minus_checked((int)x), (int)(0u - x), x);
        }
    }
    CHECK_SAME(minus_wrapping(INT_MIN), INT_MIN, 0);
    puts("ok");
}
