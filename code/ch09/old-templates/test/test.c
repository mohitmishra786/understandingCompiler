#include <stdbool.h>
#include "check.h"
bool prime_old(unsigned), prime_new(unsigned);

int main(void)
{
    for (unsigned n = 0; n < 256; n++) {
        int divisors = 0;
        for (unsigned d = 1; d <= n; d++)
            divisors += n % d == 0;
        CHECK_SAME(prime_old(n), divisors == 2, n);
        CHECK_SAME(prime_new(n), divisors == 2, n);
    }
    puts("ok");
}
