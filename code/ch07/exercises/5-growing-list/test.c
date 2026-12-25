#include "check.h"
long sum_of_squares(long n);

int main(void)
{
    long want = 0;
    for (long n = 0; n < 3000; n++) {
        CHECK_SAME(sum_of_squares(n), want, n);
        want += n * n;
    }
    return 0;
}
