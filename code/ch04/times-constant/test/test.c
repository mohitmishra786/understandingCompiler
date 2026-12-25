#include "check.h"
int times_10(int), times_7(int), times_45(int), times_100(int), times_1000(int);
int times_7_by_hand(int), times_45_rs(int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)(check_input(i) % 4000001) - 2000000; /* no product overflows */
        CHECK_SAME(times_10(x), x * 10LL, x);
        CHECK_SAME(times_7(x), x * 7LL, x);
        CHECK_SAME(times_7_by_hand(x), x * 7LL, x);
        CHECK_SAME(times_45(x), x * 45LL, x);
        CHECK_SAME(times_45_rs(x), x * 45LL, x);
        CHECK_SAME(times_100(x), x * 100LL, x);
        CHECK_SAME(times_1000(x), x * 1000LL, x);
    }
    puts("ok");
}
