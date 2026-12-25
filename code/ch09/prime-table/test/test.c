#include <stdbool.h>
#include "check.h"
void fill_primes(void);
bool prime_c(unsigned char), prime_cpp(unsigned char), prime_rs(uint8_t), prime_zig(uint8_t);

int main(void)
{
    fill_primes();
    for (int n = 0; n < 256; n++) {
        int divisors = 0;
        for (int d = 1; d <= n; d++)
            divisors += n % d == 0;
        CHECK_SAME(prime_c((unsigned char)n), divisors == 2, n);
        CHECK_SAME(prime_cpp((unsigned char)n), divisors == 2, n);
        CHECK_SAME(prime_rs((uint8_t)n), divisors == 2, n);
        CHECK_SAME(prime_zig((uint8_t)n), divisors == 2, n);
    }
    puts("ok");
}
