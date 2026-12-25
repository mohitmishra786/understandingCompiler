#include "check.h"
unsigned long small_sum(void), large_sum(void);

int main(void)
{
    unsigned long total = 0;
    for (unsigned long i = 1; i <= 3000000; i++) {
        total += i * i;
        if (i == 100)
            CHECK_SAME(small_sum(), total, 100);
    }
    CHECK_SAME(large_sum(), total, 3000000);
    return 0;
}
