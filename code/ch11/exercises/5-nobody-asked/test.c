#include <stdbool.h>
#include "check.h"
typedef long version(const int *x, long n);
version *pick(void);
static int asked;
bool has_avx2(void) { asked++; return false; } /* pretend that it is old */

long sum_plain(const int *x, long n)
{
    long sum = 0;
    for (long i = 0; i < n; i++)
        sum += x[i];
    return sum;
}

long sum_avx2(const int *x, long n) { (void)x; (void)n; return -1; }

int main(void)
{
    int x[3] = {1, 2, 3};
    for (int i = 0; i < 1000; i++)
        CHECK_SAME(pick()(x, 3), 6, i);
    CHECK_SAME(asked, 1, 1000);
    return 0;
}
