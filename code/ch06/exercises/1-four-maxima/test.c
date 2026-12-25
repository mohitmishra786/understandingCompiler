#include "check.h"
int largest(const int *, long);

int main(void)
{
    int x[40];
    for (int i = 0; i < 100000; i++) {
        long n = 1 + random_below(40);
        for (long k = 0; k < n; k++)
            x[k] = (int)random_u32() | (i % 3 == 0 ? INT_MIN : 0);
        int want = x[0];
        for (long k = 1; k < n; k++)
            want = x[k] > want ? x[k] : want;
        CHECK_SAME(largest(x, n), want, n);
    }
    return 0;
}
